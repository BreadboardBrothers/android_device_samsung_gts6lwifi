#
# SPDX-FileCopyrightText: 2026 BreadboardBrothers
# SPDX-License-Identifier: Apache-2.0
#

TARGET_IS_TABLET := true
# Must be set before sm8150-common. BoardConfig.mk sets it again for the
# vintf / RIL-service side, which is a separate include.
TARGET_IS_WIFI-ONLY := true

# Inherit from sm8150-common
$(call inherit-product, device/samsung/sm8150-common/common.mk)

# Shipping API level (stock ro.product.first_api_level, same as SM-T865)
PRODUCT_SHIPPING_API_LEVEL := 28

# AAPT
PRODUCT_AAPT_CONFIG := normal
PRODUCT_AAPT_PREF_CONFIG := xhdpi

# Boot animation
TARGET_SCREEN_HEIGHT := 1600
TARGET_SCREEN_WIDTH := 2560

# Audio and init are built by the LTE tree. Same amplifiers, same panel.
PRODUCT_PACKAGES += \
    audio_amplifier.msmnile \
    libspeakereq.gts6l \
    init.gts6l.rc

# Paths are absolute. Product makefiles do not get LOCAL_PATH.
PRODUCT_COPY_FILES += \
    device/samsung/gts6l/configs/audio/audio_effects.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_effects.xml \
    device/samsung/gts6l/configs/display/display_id_4630947232161729153.xml:$(TARGET_COPY_OUT_VENDOR)/etc/displayconfig/display_id_4630947232161729153.xml \
    device/samsung/gts6l/configs/thermal/thermal_info_config.json:$(TARGET_COPY_OUT_VENDOR)/etc/thermal_info_config.json \
    device/samsung/gts6l/configs/idc/sec_e-pen.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/sec_e-pen.idc \
    device/samsung/gts6l/configs/idc/sec_touchscreen.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/sec_touchscreen.idc

# Overlays (same panel and settings as the LTE tablet)
DEVICE_PACKAGE_OVERLAYS += \
    device/samsung/gts6l/overlay

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    device/samsung/gts6lwifi \
    device/samsung/gts6l

# Wi-Fi vendor blobs. Not the gts6l makefile: that one pulls the LTE set.
$(call inherit-product, vendor/samsung/gts6lwifi/gts6lwifi-vendor.mk)
