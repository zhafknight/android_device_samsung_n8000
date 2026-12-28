# SPDX-License-Identifier: Apache-2.0

include device/samsung/n80xx-common/BoardConfigCommon.mk

# Kernel
BOARD_KERNEL_APPEND_DTBS := samsung/exynos4412-p4note-n8000.dtb
TARGET_KERNEL_CONFIG_EXT += device/samsung/n8000/kconfigs/n8000.config

# OTA assert
TARGET_OTA_ASSERT_DEVICE := n8000,GT-N8000,p4noterf,p4noterfxx
