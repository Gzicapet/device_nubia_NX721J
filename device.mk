#
# Copyright (C) 2023 The Android Open Source Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Configure base.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Configure core_64_bit_only.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# Configure Virtual A/B
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota.mk)

# Configure virtual_ab compression.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)

# Configure emulated_storage.mk
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

# Configure the recovery common.mk.
# OrangeFox/TWRP trees ship vendor/twrp; PBRP's manifest_pb ships vendor/pb and
# links vendor/twrp/config/common.mk -> vendor/pb/config/common.mk, so inherit
# exactly ONE of them (including both doubles += variables such as
# TW_OVERRIDE_SYSTEM_PROPS and breaks the recovery build).
ifneq ($(wildcard vendor/pb/config/common.mk),)
$(call inherit-product, vendor/pb/config/common.mk)
else
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)
endif

PRODUCT_PACKAGES += \
    bootctrl.nubia_sm8650.recovery \
    android.hardware.boot@1.2-impl-qti.recovery \
    qcom_decrypt \
    qcom_decrypt_fbe

# SHIPPING API
PRODUCT_SHIPPING_API_LEVEL := 32

# VNDK API
PRODUCT_TARGET_VNDK_VERSION := 34

# Dynamic partitions
PRODUCT_USE_DYNAMIC_PARTITIONS := true

#Otacert
#PRODUCT_EXTRA_RECOVERY_KEYS =+ $(DEVICE_PATH)/security/otacert

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

TWRP_REQUIRED_MODULES += \
    myos_prebuilt
