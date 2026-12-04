#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-2.0-only
set -euo pipefail

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
build_dir=${BUILD_DIR:-"$repo_dir/build/openwrt"}
jobs=${BUILD_JOBS-8}
release=v25.12.6
expected_commit=64900e756efa667774214f9c6b17c113222e01f7

if [[ ! "$jobs" =~ ^[1-9][0-9]*$ ]]; then
  echo 'BUILD_JOBS must be a positive integer without leading zeroes.' >&2
  exit 1
fi
if [[ -e "$build_dir" ]]; then
  echo "BUILD_DIR already exists; choose a new empty path: $build_dir" >&2
  exit 1
fi
for tool in git make gcc g++ python3 perl patch diff cmp; do
  command -v "$tool" >/dev/null || { echo "Missing build prerequisite: $tool" >&2; exit 1; }
done

mkdir -p -- "$(dirname -- "$build_dir")"
git clone --depth 1 --single-branch --branch "$release" \
  https://github.com/openwrt/openwrt.git "$build_dir"
cd -- "$build_dir"
[[ $(git rev-parse HEAD) == "$expected_commit" ]] || {
  echo 'Unexpected source commit; refusing to continue.' >&2; exit 1;
}
git apply --check "$repo_dir/patches/0001-ramips-add-keenetic-kn1211.patch"
git apply "$repo_dir/patches/0001-ramips-add-keenetic-kn1211.patch"
cmp feeds.conf.default "$repo_dir/config/feeds.conf"
cp "$repo_dir/config/feeds.conf" feeds.conf

run_logged() {
  local logfile=$1
  shift
  if ! "$@" >"$logfile" 2>&1 </dev/null; then
    tail -n 60 "$logfile" >&2
    echo "Failed; full log: $build_dir/$logfile" >&2
    return 1
  fi
}

run_logged feeds-update.log ./scripts/feeds update -a
python3 - <<'PY'
from pathlib import Path
import subprocess
for line in Path('feeds.conf').read_text().splitlines():
    if not line or line.startswith('#'):
        continue
    kind, name, spec = line.split()
    assert kind == 'src-git' and '^' in spec, line
    expected = spec.rsplit('^', 1)[1]
    actual = subprocess.check_output(['git', '-C', 'feeds/' + name, 'rev-parse', 'HEAD'], text=True).strip()
    assert actual == expected, (name, expected, actual)
PY
# Register only LuCI and its dependencies. Registering all optional packages in
# these pinned feeds exposes an unrelated weechat Kconfig dependency cycle.
run_logged feeds-install.log ./scripts/feeds install luci
cp "$repo_dir/config/minimal.config" .config
run_logged defconfig.log make defconfig
run_logged prereq.log make -j1 prereq
for logfile in feeds-install.log defconfig.log prereq.log; do
  if grep -Ei 'recursive dependency detected|(^|[[:space:]])error:|fatal:' "$logfile"; then
    echo "Configuration errors in $logfile; refusing to compile." >&2
    exit 1
  fi
done
run_logged build.log make -j"$jobs" V=s
printf 'Images and checksums: %s/bin/targets/ramips/mt76x8/\n' "$build_dir"
