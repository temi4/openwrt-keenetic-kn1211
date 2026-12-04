# Initial KN-1211 installation through OpenWrt 19.07

[English](INSTALL-19.en.md) | [Русский](INSTALL-19.ru.md) · [Main README](../README.md)

This retained checklist is written in our own words from the author's [KN-1211 guide](https://telegra.ph/OpenWrt-for-Keenetic-KN-1211-01-18) and its referenced [KN-1210 procedure — method example only](https://telegra.ph/OpenWrt-for-Keenetic-KN-1210-10-20). **Use only KN-1211 files. Do not use the KN-1210 archive or firmware.** We have not independently repeated the stock/transitional stage. Our hardware evidence starts with an already installed custom 19.07.7, followed by successful boot of our 25.12.6 build.

## Retained files

Download from [release v25.12.6-kn1211-r1](https://github.com/temi4/openwrt-keenetic-kn1211/releases/tag/v25.12.6-kn1211-r1):

- [KN-1211-OpenWrt-original.zip](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/KN-1211-OpenWrt-original.zip): unchanged historical installation bundle, **4,812,743 bytes**. Contains the Windows recovery utility, its configuration and KN-1211 transitional image.
- [openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin): unchanged historical working 19.07.7 sysupgrade, **4,129,564 bytes**.
- [SHA256SUMS](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/SHA256SUMS): all four release binaries. Verify the files you use, for example on Linux with `sha256sum --ignore-missing -c SHA256SUMS`; each downloaded file must report `OK`.

Both legacy files came from the repository owner's existing KN-1211 backup. Their published hashes were computed from those preserved copies; they are **not upstream signatures or independent author authenticity attestations**. They were not rebuilt or modified for this release. Third-party licenses apply; the repository's GPL text does not relicense the Windows utility or the archive contents. We did not execute the utility during preparation.

Archive inventory (two directory entries and four files):

```text
KN-1211-OpenWrt/
KN-1211-OpenWrt/fw/
KN-1211-OpenWrt/fw/openwrt-kn-1211-tftp-breed.bin
KN-1211-OpenWrt/fw.ini
KN-1211-OpenWrt/krutil_ru.exe
KN-1211-OpenWrt/readme.txt
```

The transitional `.bin` starts with a Linux/MIPS uImage header identifying kernel **4.14.209**. The word `breed` in its filename **does not establish which bootloader is installed**, nor prove that the file is a standalone bootloader image.

## Checklist: stock → transitional system → working 19.07.7

1. Confirm the router is **Keenetic 4G KN-1211**. Preserve current settings, calibration/bootloader backups and a verified recovery route. Use stable power. The original note mentions that older OEM firmware may be needed; **no exact KN-1211 stock version is verified here**.
2. On a Windows PC, unpack the original ZIP into its own directory, preserving `fw.ini` and the `fw/` subdirectory. Do not substitute a different model's image. The supplied configuration pairs the KN-1211 recovery filename with the included transitional payload.
3. Run the included `krutil_ru.exe` and use a direct Ethernet connection from the PC to the router's **LAN1** port for the recovery workflow. With the router powered off, **hold Reset while applying power** to enter the guide's recovery transfer process. Let the utility complete installation and the router reboot; use its indications and the original procedure for model-specific recovery controls/timing. This checklist does not supply a new bootloader flashing command.
4. After the transitional system starts, open its LuCI interface at **http://192.168.1.1/** over the direct cable. Allow **5–10 minutes** for that initial installation to settle before proceeding.
5. In the transitional system's LuCI firmware-upgrade page, select **`openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin`** and disable **Keep settings**. Let it install and reboot. Stop if the updater rejects the file; do not force a rejected image.
6. Confirm the resulting system is working and identifies itself as KN-1211/OpenWrt 19.07.7. Only then follow the [main README's clean 19 → 25 upgrade](../README.md#upgrade-from-openwrt-1907), using our **25 sysupgrade** image and requiring `sysupgrade -T` to pass. Keep settings disabled for that jump as well.

If recovery transfer or the transitional system does not behave as described, stop and establish the actual device/firmware state before trying another procedure. This legacy stage is third-party guidance, not a stage independently validated by this project.

## Limits

19.07 is our validated intermediate starting point, **not a proven fundamental technical prerequisite**. Direct stock → 25 or transitional → 25 has not been validated here and has no supplied factory-image recipe. Our current 25 images are sysupgrade/initramfs, not stock recovery images. An already working compatible 19.07 needs **no new bootloader write** to use this port's 25 upgrade. Installing U-Boot alone is not a supported shortcut; no untested U-Boot/Breed write commands are provided.
