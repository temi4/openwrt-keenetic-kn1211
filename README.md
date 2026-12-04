# OpenWrt for Keenetic 4G KN-1211

[English](README.md) | [Русский](README.ru.md)

Community port of **OpenWrt 25.12.6 with LuCI**, specifically for **Keenetic 4G KN-1211**: MT7628 family, 64 MiB RAM, 32 MiB SPI flash. The kernel reports MT7628AN; the physical chip marking under the heatsink was not inspected, and the wiki lists MT7628NN. This is a custom build, not an official upstream KN-1211 release. Images for KN-1212 and other Keenetic models are not substitutes.

## Downloads

[Release v25.12.6-kn1211-r1](https://github.com/temi4/openwrt-keenetic-kn1211/releases/tag/v25.12.6-kn1211-r1) is an initial community release. Download the files from its assets:

| File | Purpose | Bytes |
| --- | --- | ---: |
| [openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin) | Upgrade an existing compatible OpenWrt installation; select this in LuCI | 5,898,513 |
| [openwrt-25.12.6-keenetic-kn1211-initramfs-kernel.bin](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-25.12.6-keenetic-kn1211-initramfs-kernel.bin) | Temporary RAM boot, only with a verified bootloader procedure | 5,666,963 |
| [SHA256SUMS](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/SHA256SUMS) | Checksums for all four release binaries | |

### Archived installation assets (third-party)

| File | Purpose | Bytes |
| --- | --- | ---: |
| [KN-1211-OpenWrt-original.zip](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/KN-1211-OpenWrt-original.zip) | Original unchanged recovery/transitional 19 installation bundle | 4,812,743 |
| [openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin) | Preserved working third-party 19.07.7 intermediate system | 4,129,564 |

The retained [19.07 installation checklist](docs/INSTALL-19.en.md) explains these legacy files, their provenance and the unvalidated third-party initial stage. Published hashes identify the preserved owner-provided copies, not upstream signatures.

**For upgrading to 25, select the 25 sysupgrade image in the firmware upgrade GUI. Do not select initramfs there.** There is no **25 factory/recovery image or tested direct stock-to-25 procedure**. The third-party legacy recovery bundle and retained 19 checklist are provided separately. Binaries are release assets, not Git source files.

## Included

Default base networking, Wi-Fi, LAN/WAN, DHCP/DNS, firewall4, SSH, PPPoE, IPv6, USB 2 controller support and LuCI. No added VPN, USB-modem or USB-storage packages. Linux is 6.12.112; the package manifest contains 140 installed packages including dependencies. SquashFS uses 256 KiB blocks for this 64 MiB device.

The device tree preserves the historical working KN-1211 layout: primary `firmware` starts at `0x50000`, size `0xf60000`. Bootloader, configuration/calibration and second-slot partitions are read-only in the new tree. No flash concatenation or bootloader replacement is used. This preserves the layout; it is not a guarantee that arbitrary stock recovery tools accept these images.

## First installation from KeeneticOS

Our hardware validation covers **an already installed external OpenWrt 19.07.7 → this 25.12.6 build booting successfully**. We have not independently validated the original stock-to-transitional installation procedure.

The recommended documented route is the author's [KN-1211 installation guide](https://telegra.ph/OpenWrt-for-Keenetic-KN-1211-01-18), then a working external **19.07** environment, followed by the clean **25.12.6 sysupgrade** described below. The KN-1211 guide links to the detailed [KN-1210 procedure — method example only](https://telegra.ph/OpenWrt-for-Keenetic-KN-1210-10-20). **Use only KN-1211 files from the primary KN-1211 page: do not use the KN-1210 firmware/archive.** Our own [retained initial-installation checklist](docs/INSTALL-19.en.md) keeps the essential third-party steps and download links locally. The original bundle and working 19.07.7 image are archived unchanged as release assets; the original articles are cited rather than copied in full.

19.07 is the validated intermediate starting point for our upgrade, not a proven fundamental technical requirement. **Direct KeeneticOS → 25 or transitional firmware → 25 is untested here**; this repository supplies no factory-image recipe for it and does not recommend it as a documented shortcut. Merely installing U-Boot is also not a supported shortcut; we do not establish which bootloader another device has or supply untested bootloader flashing commands.

If compatible OpenWrt 19.07 is already working, this port's 19 → 25 upgrade requires **no new bootloader write**. Continue with the existing-OpenWrt instructions below.

## Upgrade from OpenWrt 19.07

The tested starting point was the existing custom OpenWrt 19.07.7 installation for this exact board. Save your configuration and bootloader/calibration backups before upgrading. Preserve access to the known working firmware and a verified recovery method.

Use a **clean installation** when moving from 19.07 to 25.12.6. Do not retain the old configuration, overlay or installed packages. Recreate network settings afterward.

1. Connect to the KN-1211 directly over Ethernet and confirm the device model. UART provides console access and boot logs; the image itself can be transferred over Ethernet. A reliable serial connection is useful for observing this initial custom port.
2. Download `SHA256SUMS` and the desired image. On Linux, verify the downloaded files with `sha256sum --ignore-missing -c SHA256SUMS`; the other image is optional. Ensure the image you downloaded is reported as `OK`.
3. Copy **the sysupgrade image** into the router's RAM, for example `/tmp/`. Ensure enough free RAM and stable power.
4. On the router, run:

   ```sh
   sysupgrade -T /tmp/openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin
   ```

   **The test must pass. If it rejects the image, stop; do not use `-F` to force it.** Passing the test checks acceptance by that installed updater; it does not prove every hardware function.
5. To install from the console after the test passes:

   ```sh
   sysupgrade -n /tmp/openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin
   ```

   Alternatively, in LuCI choose **the sysupgrade file** and disable **Keep settings**. Apply the same compatibility requirement; do not bypass an image rejection.
6. Allow the first boot to finish. In the observed boot, JFFS2 initialization/erasure finished at approximately **89 seconds**. Wait at least about 90 seconds and watch the console rather than interrupting power during initialization. Reconnect, set a password and configure the network/LuCI.

UART settings used: **115200, 8N1**. Board TX connects to adapter RX, board RX to adapter TX, with common ground. The adapter's power pin is not needed. See the [PCB/UART photo](https://openwrt.org/_media/media/keenetic/kn-1211_pcb_uart.jpg) (temi4, CC BY-SA 4.0). No bootloader TFTP/RAM command sequence is claimed as tested here.

## What has been verified

| Check | Evidence/status |
| --- | --- |
| Build | Completed successfully on Linux from pinned 25.12.6 source and feeds |
| Image integrity | SHA256, uImage header/payload CRC, Linux/MIPS/LZMA, load/entry `0x80000000` checked |
| Image metadata | `keenetic,kn-1211`, `ramips/mt76x8`, version 25.12.6; sysupgrade fits the 15.375 MiB slot |
| Boot on hardware | UART showed 64 MiB RAM, mounted SquashFS, procd initialization and mt76 firmware initialization |
| Ethernet | LAN port 1 link and bridge forwarding appeared in the boot log |
| First boot | JFFS2 initialization completed around 89 seconds; owner reported healthy operation |
| DHCP, WAN routing, Wi-Fi client traffic, LuCI interaction | Not independently exercised end to end |
| Buttons and USB peripherals | Not independently tested |
| Initramfs RAM boot/recovery | Image built and checked; bootloader procedure not tested |

No raw device logs, LAN/VPN settings or private backups are included. This is an early community release; the matrix above describes the evidence rather than full functional certification.

## Build

Use a normal, non-root Linux build account with the [OpenWrt build prerequisites](https://openwrt.org/docs/guide-developer/toolchain/install-buildsystem) installed. The script does not install system packages or use sudo. The original build used eight jobs; allow sufficient disk space and RAM for the toolchain.

```sh
git clone https://github.com/temi4/openwrt-keenetic-kn1211.git
cd openwrt-keenetic-kn1211
BUILD_JOBS=8 ./build.sh
```

`BUILD_DIR=/path/to/new-directory` can select another build directory. The path must not exist; the script refuses to reset, delete or overwrite an existing build. It clones official tag `v25.12.6`, verifies commit `64900e756efa667774214f9c6b17c113222e01f7`, applies the patch, verifies pinned feed commits, registers only LuCI and its dependencies, and runs noninteractive `defconfig`, `prereq` and compilation. Interactive `menuconfig` is unnecessary.

Registering every optional feed package at these pins exposed an unrelated weechat Kconfig dependency cycle during preparation. The targeted registration used here avoids that graph without changing the source/feed pins.

Output: `build/openwrt/bin/targets/ramips/mt76x8/`. Upstream-generated filenames differ from the shorter versioned names used for release assets; the distributed image bytes are unchanged. Logs remain in the build directory. Exact build information and package versions are in [build-info/](build-info/); inputs are [config/](config/) and [patches/](patches/). A new build is not promised to be byte-identical across arbitrary host environments.

## Thanks

If you'd like to thank the author, please consider adding a link to [jsprav.ru](https://jsprav.ru/) on your website.

## References and licenses

[KN-1211 device page](https://openwrt.org/toh/hwdata/keenetic/keenetic_kn-1211) · [Pinned OpenWrt source](https://github.com/openwrt/openwrt/tree/64900e756efa667774214f9c6b17c113222e01f7) · [Upstream patch submission guidance](https://openwrt.org/submitting-patches)

This repository does not submit an upstream PR. See [LICENSE](LICENSE) and [NOTICE](NOTICE). Individual source/component licenses, including the DTS dual-license notice, continue to apply.
