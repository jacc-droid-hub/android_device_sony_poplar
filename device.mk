#
# Copyright (C) 2017-2026 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

### COMMON
$(call inherit-product, device/sony/yoshino-common/yoshino.mk)
### PROPRIETARY VENDOR FILES
$(call inherit-product, vendor/sony/poplar/poplar-vendor.mk)

DEVICE_PATH := device/sony/poplar

# Soong
PRODUCT_SOONG_NAMESPACES += \
    $(DEVICE_PATH)

# Device uses high-density artwork where available
PRODUCT_AAPT_CONFIG := normal hdpi xhdpi xxhdpi
PRODUCT_AAPT_PREF_CONFIG := xxhdpi

DEVICE_PACKAGE_OVERLAYS += \
    $(DEVICE_PATH)/overlay

PRODUCT_ENFORCE_RRO_EXCLUDED_OVERLAYS += \
    $(DEVICE_PATH)/overlay/packages/apps/CarrierConfig

### DEVICE INIT
PRODUCT_PACKAGES += \
    init.recovery.poplar \
    init.poplar \
    fstab.poplar \
    ueventd.poplar

### LIGHT
TARGET_USE_YOSHINO_LIGHT_SERVICE := true

### NFC
PRODUCT_PACKAGES += \
    android.hardware.nfc@1.1-service

### Touch: stock's per-phone ClearPad config (touch.pressure.scale differs between phones)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/config/idc/clearpad.idc:$(TARGET_COPY_OUT_VENDOR)/usr/idc/clearpad.idc

### Stock camera: whitelist CameraCommon like stock (see the file)
PRODUCT_COPY_FILES += \
    $(DEVICE_PATH)/config/sysconfig/sony-camera-sysconfig.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/sony-camera-sysconfig.xml
