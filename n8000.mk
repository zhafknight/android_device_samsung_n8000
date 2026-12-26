# SPDX-License-Identifier: Apache-2.0

$(call inherit-product, device/samsung/n80xx-common/n80xx-common.mk)

N8000_PATH := device/samsung/n8000
N8000_FW := $(N8000_PATH)/firmware

# Overlays
DEVICE_PACKAGE_OVERLAYS += $(N8000_PATH)/overlay

PRODUCT_PACKAGES += \
    FrameworkResOverlayN8000

# RIL
PRODUCT_PACKAGES += \
    android.hardware.radio.service-aidl.xmm6262 \
    android.hardware.telephony.gsm.prebuilt.xml

# Rootdir
PRODUCT_COPY_FILES += \
    $(N8000_PATH)/rootdir/init.target.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.target.rc

# Firmware
PRODUCT_COPY_FILES += \
    $(N8000_FW)/brcm/BCM4334B0.samsung,n8000.hcd:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/BCM4334B0.samsung,n8000.hcd \
    $(N8000_FW)/brcm/brcmfmac4334-sdio.samsung,n8000.txt:$(TARGET_COPY_OUT_VENDOR)/firmware/brcm/brcmfmac4334-sdio.samsung,n8000.txt

# Properties
include $(N8000_PATH)/vendor_prop.mk
