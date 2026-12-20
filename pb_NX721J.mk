#
# PBRP (PitchBlack Recovery Project) product definition for
# Nubia Z60 Ultra (NX721J).
#
# Added 2026-12-19 for the PBRP build.
# PBRP expects the product file to be named pb_<device>.mk and the
# PRODUCT_NAME to be pb_<device> (lunch pb_NX721J-eng).
#

DEVICE_PATH := device/nubia/NX721J

# Inherit from device.mk configuration
$(call inherit-product, $(DEVICE_PATH)/device.mk)

# Release name
PRODUCT_RELEASE_NAME := NX721J

## Device identifier
PRODUCT_DEVICE := NX721J
PRODUCT_NAME := pb_NX721J
PRODUCT_BRAND := Nubia
PRODUCT_MODEL := Nubia Z60 Ultra
PRODUCT_MANUFACTURER := Nubia

# Assert
TARGET_OTA_ASSERT_DEVICE := NX721J
