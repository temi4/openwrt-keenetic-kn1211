## English

Initial **community prerelease** for **Keenetic 4G KN-1211 only**, based on OpenWrt **25.12.6**, Linux **6.12.112**, base networking + LuCI. MT7628 family, 64 MiB RAM, 32 MiB flash. Kernel reports MT7628AN; physical chip marking was not inspected. Not an official upstream KN-1211 image.

- **GUI/installed OpenWrt upgrade:** `openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin` (5,898,513 bytes).
- **Temporary RAM boot only:** `openwrt-25.12.6-keenetic-kn1211-initramfs-kernel.bin` (5,666,963 bytes); bootloader procedure not tested. Do not select it in LuCI.
- Verify the downloaded files against `SHA256SUMS` (all four binaries). No **25 factory image or tested direct stock-to-25 procedure** is supplied; the archived third-party 19 installation bundle and our retained checklist are provided separately.
- From 19.07, use a clean installation: save backups, require `sysupgrade -T` to pass, then use `sysupgrade -n`, or disable **Keep settings** in LuCI. Never force a rejected image with `-F`.
- First boot JFFS2 initialization completed around 89 seconds on the observed device; allow at least about 90 seconds and monitor the console.

Confirmed: successful build, image SHA/CRC/metadata, actual hardware boot through procd/mt76 initialization, LAN-port link/bridge forwarding. Owner reports healthy operation. Independent end-to-end DHCP/WAN/Wi-Fi-client/LuCI/button/USB-peripheral tests remain outstanding. Bootloader/calibration and secondary-slot partitions are preserved read-only in the port.

Full instructions and evidence: [README](https://github.com/temi4/openwrt-keenetic-kn1211#readme). Source patch, build script, fixed feed references and build manifest are included in the repository. Component licenses continue to apply; see LICENSE/NOTICE.

**Archived legacy installation files:** [original KN-1211 ZIP](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/KN-1211-OpenWrt-original.zip) (4,812,743 bytes) and [working 19.07.7 sysupgrade](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin) (4,129,564 bytes), unchanged from the owner's backup. Hashes identify retained copies, not upstream signatures; component licenses still apply. Our [retained English checklist](https://github.com/temi4/openwrt-keenetic-kn1211/blob/main/docs/INSTALL-19.en.md) keeps the initial steps available locally.

**First installation from KeeneticOS:** the documented route is the external [KN-1211 guide](https://telegra.ph/OpenWrt-for-Keenetic-KN-1211-01-18) → working external 19.07 → this clean 25 sysupgrade. Its detailed reference is the [KN-1210 procedure — method example only](https://telegra.ph/OpenWrt-for-Keenetic-KN-1210-10-20): use **only KN-1211 files from the primary KN-1211 page**, never the KN-1210 archive/image. The third-party initial procedure was not independently validated here; our hardware evidence starts with installed 19.07.7 → 25 booting. 19 is a validated intermediate, not a proven fundamental prerequisite. Direct stock/transitional → 25 is untested and has no supplied factory recipe; installing U-Boot alone is not a supported shortcut. An already working compatible 19.07 installation needs no new bootloader write for this port's upgrade.

## Русский

Первый **неофициальный предварительный выпуск только для Keenetic 4G KN-1211** на OpenWrt **25.12.6**, ядро **6.12.112**, базовая сеть + LuCI. Семейство MT7628, 64 МиБ RAM, 32 МиБ flash. Ядро определяет MT7628AN; физическую маркировку чипа не проверяли. Это не официальный upstream-образ KN-1211.

- **Обновление через GUI/из установленного OpenWrt:** `openwrt-25.12.6-keenetic-kn1211-sysupgrade.bin` (5 898 513 байт).
- **Только временный запуск в RAM:** `openwrt-25.12.6-keenetic-kn1211-initramfs-kernel.bin` (5 666 963 байт); процедура загрузчика не проверена. Не выбирайте этот файл в LuCI.
- Сверьте скачанные файлы с `SHA256SUMS` (все четыре бинарных файла). **Factory-образа 25 и проверенной прямой установки штатная → 25 нет**; старый сторонний комплект установки 19 и наша сохранённая инструкция предоставлены отдельно.
- С 19.07 нужна чистая установка: сохраните резервные копии, обязательно успешно выполните `sysupgrade -T`, затем используйте `sysupgrade -n` либо отключите **Keep settings / Сохранить настройки** в LuCI. Не прошивайте отклонённый образ принудительно через `-F`.
- На наблюдавшемся устройстве инициализация JFFS2 при первом запуске завершилась примерно на 89-й секунде; подождите хотя бы около 90 секунд и следите за консолью.

Подтверждены успешная сборка, SHA/CRC/метаданные образов, реальная загрузка до инициализации procd/mt76, линк LAN-порта и forwarding моста. Владелец сообщил о нормальной работе. Независимые полные проверки DHCP/WAN/клиента Wi-Fi/LuCI/кнопок/USB-периферии ещё не проведены. Разделы загрузчика/калибровок и второго слота в порте сохранены только для чтения.

Полная инструкция и подтверждения: [README на русском](https://github.com/temi4/openwrt-keenetic-kn1211/blob/main/README.ru.md). В репозитории находятся патч, скрипт сборки, закреплённые feeds и сведения о составе образа. Лицензии компонентов продолжают действовать; см. LICENSE/NOTICE.

**Сохранённые старые установочные файлы:** [исходный ZIP KN-1211](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/KN-1211-OpenWrt-original.zip) (4 812 743 байта) и [рабочий sysupgrade 19.07.7](https://github.com/temi4/openwrt-keenetic-kn1211/releases/download/v25.12.6-kn1211-r1/openwrt-19.07.7-keenetic-kn1211-sysupgrade.bin) (4 129 564 байта), без изменений из резервной копии владельца. Хеши определяют сохранённые копии, а не являются подписями upstream; лицензии компонентов продолжают действовать. Наша [сохранённая русская инструкция](https://github.com/temi4/openwrt-keenetic-kn1211/blob/main/docs/INSTALL-19.ru.md) оставляет первоначальные шаги доступными локально.

**Первая установка из KeeneticOS:** документированный путь — внешняя [инструкция KN-1211](https://telegra.ph/OpenWrt-for-Keenetic-KN-1211-01-18) → рабочая внешняя 19.07 → чистый sysupgrade до этой 25. Она ссылается на подробный [порядок для KN-1210 — только пример метода](https://telegra.ph/OpenWrt-for-Keenetic-KN-1210-10-20): нужны **только файлы KN-1211 с основной страницы KN-1211**, а не архив/образ KN-1210. Сторонний первоначальный этап мы независимо не проверяли; наше подтверждение на устройстве начинается с установленной 19.07.7 → загрузки 25. Версия 19 — проверенная промежуточная система, а не доказанное фундаментальное требование. Прямой переход штатная/переходная → 25 не проверен, factory-рецепта нет; установка одного U-Boot не является поддерживаемым сокращённым путём. Для обновления уже работающей совместимой 19.07 этим портом новая запись загрузчика не нужна.
