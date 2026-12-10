#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 Team Win Recovery Project
#

DEVICE_PATH := device/advan/A1013

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Copy prebuilt dtb directly to product output for ninja
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/prebuilt/dtb.img:dtb.img \
    $(DEVICE_PATH)/prebuilt/dtb.img:dtb

# Device identifier
PRODUCT_DEVICE := A1013
PRODUCT_NAME := twrp_A1013
PRODUCT_BRAND := ADVAN
PRODUCT_MODEL := 1013
PRODUCT_MANUFACTURER := ADVAN

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRODUCT_NAME="TAB_VX_LITE" \
    PRODUCT_DEVICE="ADVAN_TAB_VX_LITE" \
    TARGET_DEVICE="A1013"
