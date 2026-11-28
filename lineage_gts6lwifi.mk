#
# SPDX-FileCopyrightText: 2026 BreadboardBrothers
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
# 32-bit userspace is needed (stock camera stack is 32-bit), so core_64_bit, not _only.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
# The stock HIDL CAS service is shipped from the stock vendor; keep base_vendor.mk
# from adding the AOSP one, which installs to the same paths.
TARGET_REQUIRES_HIDL_CAS_HAL := false
# Before the device makefile, which inherits sm8150-common. That makefile
# skips telephony permissions, IPACM and the Samsung RIL packages when set.
TARGET_IS_WIFI-ONLY := true
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from gts6lwifi device
$(call inherit-product, device/samsung/gts6lwifi/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet.mk)

PRODUCT_NAME := lineage_gts6lwifi
PRODUCT_DEVICE := gts6lwifi
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-T860
PRODUCT_CHARACTERISTICS := tablet

PRODUCT_GMS_CLIENTID_BASE := android-samsung

# Aimed at T860XXS5DWH1 (Android 12, SPL 2023-08-01), which matches
# VENDOR_SECURITY_PATCH in sm8150-common. The product name gts6lwifixx
# follows the LTE tree's gts6lxx pattern. A public DWH1 device report
# listed gts6lwifieea instead. This string was not read from a T860
# build.prop. It is not a Play Integrity spoof.
PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="gts6lwifixx-user 12 SP1A.210812.016 T860XXS5DWH1 release-keys" \
    BuildFingerprint=samsung/gts6lwifixx/gts6lwifi:12/SP1A.210812.016/T860XXS5DWH1:user/release-keys \
    DeviceProduct=gts6lwifixx \
    SystemName=gts6lwifixx
