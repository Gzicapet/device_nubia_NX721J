#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

PRODUCT_MAKEFILES := \
    $(LOCAL_DIR)/twrp_NX721J.mk \
    $(LOCAL_DIR)/pb_NX721J.mk

COMMON_LUNCH_CHOICES := \
    twrp_NX721J-eng \
    pb_NX721J-eng
