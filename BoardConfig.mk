#
# SPDX-FileCopyrightText: 2026 BreadboardBrothers
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/samsung/gts6lwifi

# Before BoardConfigCommon.mk, which adds the radio HAL manifest otherwise.
TARGET_IS_WIFI-ONLY := true

# Partition sizes from the SM-T860 itself (blockdev --getsize64), not the
# SM-T865 PIT. boot, cache, dtbo and recovery match the T865. system does not:
# T860 system is 6534725632 bytes, 104 MiB smaller. There is no super partition.
# vendor (1379926016) and product (1048576000) are separate physical partitions
# and are not used; dynamic partitions are retrofitted into system, as on gts6l.
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_CACHEIMAGE_PARTITION_SIZE := 419430400
BOARD_DTBOIMG_PARTITION_SIZE := 10485760
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 82792448

# Dynamic partitions in SYSTEM only
BOARD_SUPER_PARTITION_SIZE := 6534725632
# BOARD_SUPER_PARTITION_SIZE - 4 MiB overhead
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6530531328

# Inherit from sm8150-common
include device/samsung/sm8150-common/BoardConfigCommon.mk

# The common BoardConfig turns the vendor RIL service on unconditionally.
ENABLE_VENDOR_RIL_SERVICE := false

# Display
TARGET_SCREEN_DENSITY := 360

# Audio: device amplifier hook lives in device/samsung/gts6l
AUDIO_FEATURE_ENABLED_EXT_AMPLIFIER := true

# Kernel (Wi-Fi defconfig; the Makefile emits r02 and r06 overlays)
TARGET_KERNEL_CONFIG := gts6lwifi_eur_open_defconfig

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Recovery (stock ro.minui.default_rotation). Same panel as SM-T865.
TARGET_RECOVERY_DEFAULT_ROTATION := ROTATION_LEFT

# SELinux and VINTF are the LTE files. The esfp0 fingerprint rule and the
# camera manifest apply to both, and the battery-temp allow lives there.
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/gts6l/sepolicy/vendor
DEVICE_MANIFEST_FILE += device/samsung/gts6l/vintf/manifest.xml
