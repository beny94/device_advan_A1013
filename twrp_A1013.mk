#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 Team Win Recovery Project
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/vabc_features.mk)

# Inherit some common TWRP stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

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
