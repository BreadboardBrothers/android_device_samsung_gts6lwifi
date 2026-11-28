# Device tree for the Samsung Galaxy Tab S6 Wi-Fi (gts6lwifi)

LineageOS 24.0 product for the Samsung Galaxy Tab S6 Wi-Fi (SM-T860).
The LTE sibling is `android_device_samsung_gts6l` (SM-T865). This tree is
thin: audio, init, overlay, SELinux and the camera VINTF come from that
tree. `sm8150-common` already skips telephony when `TARGET_IS_WIFI-ONLY`
is set.

| Basic                   | Spec Sheet                                         |
|------------------------:|:---------------------------------------------------|
| SoC                     | Qualcomm SM8150 / SM8150P Snapdragon 855           |
| Display                 | 10.5" 2560x1600 Super AMOLED, S Pen                |
| Fingerprint             | Optical under-display (Egis ET713)                 |
| Cameras                 | 13 MP + 5 MP UW rear, 8 MP front                   |
| Radio                   | None. Do not flash this on SM-T865.                |

## Status

Unofficial, and **not tested**. No SM-T860 was available when this product
was added, and it has not been compiled against a LineageOS tree. Partition
sizes are the T865 PIT numbers. The rev06 DTBO board-id `<0x10008 0x6>` is
inferred. Vendor blobs are not in this repository.

Firmware the assert accepts:

| Bootloader | Notes |
|---|---|
| `T860XXS5DWH1` | 2023-08-03, SPL 2023-08-01. The build this tree is aimed at. |
| `T860XXU5DXJ1` | 2024-10-03. Listed, not tested. |
| `T860ZCS5DWH2` | China. Listed, not tested. |

There is no U6 bootloader for SM-T860.

## Build

See `local_manifests`. Short form, from a LineageOS 24.0 tree:

    MODEL=SM-T860 DEVICE=gts6lwifi EXPECTED=T860XXS5DWH1 \
        .repo/local_manifests/extract-stock-blobs.sh .
    source build/envsetup.sh
    lunch lineage_gts6lwifi-cp2a-userdebug
    m bacon

## What this tree does not do

Widevine stays L3. Play Integrity is not spoofed. The whole panel still
brightens for the optical sensor. Those match the LTE port; they are not
regressions introduced here, and they are not fixed by lying about the
device.
