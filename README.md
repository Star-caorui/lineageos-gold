# LineageOS for the Redmi Note 13 5G (`gold`)

Unofficial LineageOS for the Redmi Note 13 5G. Builds: userdebug, signed with our own release keys. Not affiliated with Xiaomi, MediaTek or the LineageOS project.

| | |
| --- | --- |
| Downloads | [Releases](https://github.com/Star-caorui/lineageos-gold/releases) |
| How to build | [Building](#building) |
| Device tree | [android_device_xiaomi_gold](https://github.com/Star-caorui/android_device_xiaomi_gold), forked from [Dhterech's](https://github.com/Dhterech/android_device_xiaomi_gold) |
| Kernel | [android_kernel_xiaomi_gold](https://github.com/Star-caorui/android_kernel_xiaomi_gold): the vendor modules, the device tree blob and its overlay, built from source the way stock's are ([they match stock's](https://github.com/Star-caorui/android_kernel_xiaomi_gold/tree/OS3.0.5.0.VNQMIXM/verify)), on Google's GKI build, whose kernel and certified boot image go in unchanged; its Release workflow builds them with [android_kernel_xiaomi_gold_manifest](https://github.com/Star-caorui/android_kernel_xiaomi_gold_manifest) onto its `release` branch, which the ROM takes as prebuilt |
| Proprietary files | [android_vendor_xiaomi_gold](https://github.com/Star-caorui/android_vendor_xiaomi_gold) |

## Builds

| | Android | Latest build | |
| --- | --- | --- | --- |
| LineageOS 24.0 | 17 | [2026120901](https://github.com/Star-caorui/lineageos-gold/releases/tag/LineageOS-gold-Unofficial-24.0-Vanilla-2026120901) | Current |

## Installing

- Unlock the bootloader first. Do not relock it while this is installed.
- The package also writes the firmware: tee, modem and seven more partitions, taken from Global `OS3.0.6.0.VNQMIXM`. It leaves the preloader as it is (2026102601 and earlier wrote it too). From the release after 2026111201 on it also writes lk: stock's with [kaeru](https://github.com/Star-caorui/kaeru) put into it, which boots Android and reports the lock state as stock's lk does unless told otherwise from fastboot.
- The device has A/B slots. If the new system does not start, the phone returns to the old one.
- If you installed one of our early ROMs, you will very likely need to wipe data.
- Coming from a system with Google apps (stock, or another ROM with them), run `fastboot erase frp` before installing. Factory Reset Protection is on, as on stock, and without Google apps this build cannot clear what such a system left on the FRP partition: the setup wizard could not set a screen lock.

| Method | Status |
| --- | --- |
| Updater app (OTA) | PASS |
| `update_engine_client` over ADB | PASS |
| Recovery, ADB sideload | PASS |
| Recovery, from an SD card or a USB drive | PASS |
| First install from the stock ROM | PASS |

The Updater app does not cross from 23.2 to 24.0. For that step, install the full package by hand.

## Device

| | |
| --- | --- |
| SoC | MediaTek Dimensity 6080 (MT6833) |
| Display | 6.67" AMOLED, 1080x2400, 120 Hz |
| Rear camera | 108 MP main (Samsung HM6) + 2 MP depth |
| Front camera | 16 MP |
| Battery | 5000 mAh |
| Tested on | China model 2312DRAABC (`gold_cn`); Indian model 2312DRAABI (`gold_in_global`) |

The device tree also carries the configuration for the Indian and Global models (`iron`). Their column in the status table holds what `iron` users have reported.

## Status

The rows are the items of LineageOS's [device support requirements](https://github.com/LineageOS/charter/blob/main/device-support-requirements.md), in its order. "Not tested" means nobody has tried it yet, not that it is known to be broken. Each "Not supported" is explained under the table.

<table>
  <tr><th></th><th></th><th>gold</th><th>iron</th></tr>
  <tr><td>Audio</td><td>Audio playback for media content</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>In-call audio</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Speaker audio</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Additional audio configuration (echo cancellation, extra mics)</td><td align="center">Not tested</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Other audio outputs of the stock OS: headphone jack, Bluetooth</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Other audio outputs of the stock OS: USB-C</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>FM radio</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>RIL</td><td>Phone calls and data</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Emergency calling with a SIM inserted</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Emergency calling without a SIM inserted</td><td align="center">Not tested</td><td align="center">Not tested</td></tr>
  <tr><td>Encryption</td><td>Hardware-backed encryption</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Encryption enabled by default</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Software encryption</td><td align="center">Not tested</td><td align="center">Not tested</td></tr>
  <tr><td>Wi-Fi</td><td>Wi-Fi</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Same MAC address as on the stock OS</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Wi-Fi tethering</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>USB</td><td>File access via MTP</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>USB tethering</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>GPS</td><td>GPS</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Bluetooth</td><td>Bluetooth</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Same MAC address as on the stock OS</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Bluetooth tethering</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>aptX</td><td align="center">Not supported</td><td align="center">Not supported</td></tr>
  <tr><td>Camera</td><td>Front facing and rear camera</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>All rear cameras (two or more)</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>All front cameras (two or more)</td><td align="center">No hardware</td><td align="center">No hardware</td></tr>
  <tr><td>Video Recording</td><td>Video recording, rear camera</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Video recording, front camera</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Codecs</td><td>Hardware encoding and decoding of the codecs the stock OS supports</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Display</td><td>Same resolution as the stock OS</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Same density as the stock OS</td><td align="center">Not supported</td><td align="center">Not supported</td></tr>
  <tr><td></td><td>Additional non-USB display interfaces</td><td align="center">No hardware</td><td align="center">No hardware</td></tr>
  <tr><td></td><td>Display output the stock OS supports (Miracast)</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>HDR10 playback</td><td align="center">Not supported</td><td align="center">Not supported</td></tr>
  <tr><td>NFC</td><td>NFC</td><td align="center">No hardware</td><td align="center">PASS</td></tr>
  <tr><td>Fingerprint Sensor</td><td>Fingerprint sensor</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>IR</td><td>IR blaster</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>SD card</td><td>SD cards</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Adoptable storage</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Accelerometer</td><td>Accelerometer</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Gyroscope</td><td>Gyroscope</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Proximity</td><td>Proximity sensor</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Light</td><td>Light sensor</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Other Sensors</td><td>All other sensors of the stock OS</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Accessories</td><td>Proprietary accessories</td><td align="center">No hardware</td><td align="center">No hardware</td></tr>
  <tr><td>SELinux status</td><td>SELinux Enforcing</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Verity</td><td>Verity disabled on the system image</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td></td><td>Verity on the vendor image</td><td align="center">Not supported</td><td align="center">Not supported</td></tr>
  <tr><td>Updater</td><td>Upgrades via the Updater app and the recovery</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>FRP</td><td>Factory Reset Protection when Google apps are installed</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>LineageOS Recovery</td><td>Lineage Recovery works for installation</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
  <tr><td>Addon packages</td><td>Addon packages can be installed through Lineage Recovery</td><td align="center">PASS</td><td align="center">Not tested</td></tr>
</table>

- aptX and HDR10 playback: the stock OS does not have them either.
- Density: 440 dpi; the stock OS uses 480.
- Verity on the vendor image: off, as on the system image (the vbmeta image sets the hashtree disabled flag). With it on, every update would also have to compute the hash trees of the partitions it writes on the phone, which makes incremental updates much slower.

## Building

You need `repo` and `git-lfs`, plus the usual [LineageOS build dependencies](https://wiki.lineageos.org/devices/). This repository is the local manifest: repo reads `gold.xml` from it and leaves the other files alone.

```sh
repo init -u https://github.com/LineageOS/android.git -b lineage-24.0 --git-lfs
git clone https://github.com/Star-caorui/lineageos-gold .repo/local_manifests
repo sync -c
device/xiaomi/gold/patches/apply.sh lineage

source build/envsetup.sh
breakfast gold userdebug
m bacon
```

The output is in `out/target/product/gold/`.

`gold.xml` adds these to LineageOS's manifest and replaces none of its projects:

| Path | Repository |
| --- | --- |
| `device/xiaomi/gold` | the [device tree](https://github.com/Star-caorui/android_device_xiaomi_gold/tree/lineage-24.0) |
| `vendor/xiaomi/gold` | the [proprietary files](https://github.com/Star-caorui/android_vendor_xiaomi_gold/tree/lineage-24.0), taken from Xiaomi's stock package; its README says which one and how to check them against it |
| `device/xiaomi/gold-kernel` | the kernel, prebuilt: a tag of [android_kernel_xiaomi_gold](https://github.com/Star-caorui/android_kernel_xiaomi_gold/tree/release)'s `release` branch. To use another build, change the tag. To build the kernel from source instead, follow [android_kernel_xiaomi_gold_manifest](https://github.com/Star-caorui/android_kernel_xiaomi_gold_manifest/tree/lineage-24.0#readme) and point the device tree's `TARGET_KERNEL_DIR` at its output |
| `device/mediatek/sepolicy_vndr`, `hardware/mediatek`, `hardware/xiaomi` | LineageOS |

`apply.sh` commits the device tree's [platform patches](https://github.com/Star-caorui/android_device_xiaomi_gold/tree/lineage-24.0#platform-patches) to a few of LineageOS's projects. Run it after every `repo sync`.

## This repository

| | |
| --- | --- |
| `gold.xml` | The local manifest, see [Building](#building) |
| `.github/workflows/build.yml`, `ci/` | Build a package from source on a Google Cloud spot VM and make a draft release of it. Started by hand from the Actions tab. Each run keeps the whole log and the build tools' timing data, and its summary shows where the build time went and what it cost |
| `.github/workflows/publish.yml`, `ci/update-lists.py` | Write the update lists |
| [GitHub Issues](https://github.com/Star-caorui/lineageos-gold/issues) | Every known issue and request, reported or found, with its status |
| `updates/rk/` | The lists the Updater app reads, one per published 24.0 build signed with our release keys (rk) |
| `updates/` | The lists of the earlier builds, signed with test keys. They are no longer updated |

A 24.0 build asks for `updates/rk/<its ro.build.version.incremental>.json`. When a release is published, `.github/workflows/publish.yml` runs `ci/update-lists.py`, which rewrites the lists of the builds from 2026111201 on so that each is offered the new full package, and commits the lists to `main`. Builds before 2026111201 keep being offered 2026111201 and come to newer releases from there: they cannot install a package that writes the lk or the preloader.

Builds signed with test keys ask for `updates/<incremental>.json` instead. A test-keys build cannot install a package signed with our keys, so these lists stay as they are; to move to a release-keys build, wipe data in recovery first (Factory reset, then Format data), then install it from recovery. Wiping after installing undoes the install: the phone has virtual A/B, and recovery leaves most of an update to be merged on the first boot.

Each release built by the workflow carries `manifest-snapshot.xml`, the exact commit of every repository it was built from. Giving its URL to the workflow rebuilds that release. Releases up to 2026110501 cannot be rebuilt this way: their kernel snapshots name the four kernel module repositories that became [android_kernel_xiaomi_gold](https://github.com/Star-caorui/android_kernel_xiaomi_gold) on 2026-11-11, which no longer exist, and those up to 2026102601 also name our former forks of six LineageOS projects.

Its files also carry a signed build provenance attestation: `gh attestation verify <file> -R Star-caorui/lineageos-gold` checks that a file is the one this repository's workflow produced.

## Credits

- [Dhterech](https://github.com/Dhterech/android_device_xiaomi_gold), whose device tree ours was forked from (at `6c5bdc8`), and those he credits: xiaomi-mt6833-dev, aeronruless and linastorvaldz.
- claxten10 and [mt6833-devs](https://github.com/mt6833-devs/android_device_xiaomi_gold). Dhterech's tree is built on theirs, which makes up 204 of its 295 commits.
- [cristidclxvi](https://github.com/cristidclxvi/android_device_xiaomi_camellia) for the camellia device tree, same chip. The way double tap to wake is switched follows it, and so do two Wi-Fi settings.
- [LineageOS](https://lineageos.org), and the maintainers of its MediaTek device trees, which many of our commits follow: [android_device_motorola_mt6768-common](https://github.com/LineageOS/android_device_motorola_mt6768-common) (the stock AIDL audio service, the IMS files, the mtkpower stubs, and the changes for LineageOS 24.0 by Nolen Johnson, Michael Bestas, Nicholas Lim, Elias Gheeraert, Mashopy and Giovanni Ricca), android_device_motorola_mt6879-common, android_device_motorola_lamu, android_device_xiaomi_rosemary and android_device_xiaomi_mt6768-common.
- crDroid's android_device_xiaomi_everpal, same chip, as a reference for what to take from the stock images.
- bengris32, whose patch for Motorola's ImsService ours repeats on this device's build of the app.
- Mashopy, whose fenrir LK patches for fastbootd and libfs_avb, from [Nothing-2A](https://github.com/Nothing-2A/android_system_core), the build applies.
- [techyminati](https://github.com/techyminati/android_vendor_mediatek_ims) for the MediaTek IMS package our earlier builds used.
- The testers in the Telegram community, who ran test builds and sent logs: ukriu (call volume, charging, Bluetooth audio, USB audio, USB OTG), yuuki (call volume, app drawer stutter), affan (5G on an Indonesian carrier), and everyone else who reported a bug.
