# Turkcell T40 (ZTE, MSM8225) - TWRP recovery tree
# Verified from stock 4.1.2: boot.img header, kernel config, updater-script, init rc, splash.img.
LOCAL_PATH := device/zte/t40

TARGET_ARCH := arm
TARGET_ARCH_VARIANT := armv7-a-neon
TARGET_CPU_ABI := armeabi-v7a
TARGET_CPU_ABI2 := armeabi
TARGET_CPU_VARIANT := generic
TARGET_CPU_SMP := true
TARGET_BOARD_PLATFORM := msm7627a
TARGET_BOOTLOADER_BOARD_NAME := 7x27
TARGET_NO_BOOTLOADER := true
TARGET_NO_RADIOIMAGE := true

# Stock 3.4.0-perf kernel as prebuilt (same kernel the stock recovery uses)
TARGET_PREBUILT_KERNEL := $(LOCAL_PATH)/kernel/zImage
BOARD_KERNEL_CMDLINE := console=ttyHSL0,115200,n8 androidboot.hardware=qcom vmalloc=200M
BOARD_KERNEL_BASE := 0x00200000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_MKBOOTIMG_ARGS := --ramdisk_offset 0x01300000 --tags_offset 0x00000100

# Partitions: p8 boot, p16 recovery, p12 system, p13 data, p14 persist, p15 cache
TARGET_USERIMAGES_USE_EXT4 := true
BOARD_FLASH_BLOCK_SIZE := 4096
# Sizes from the real T40 /proc/partitions: boot p8 = 16 MiB, recovery p16 = 16 MiB
BOARD_BOOTIMAGE_PARTITION_SIZE := 16777216
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 16777216
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 805306368
BOARD_USERDATAIMAGE_PARTITION_SIZE := 2576979968
BOARD_CACHEIMAGE_PARTITION_SIZE := 268435456
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_RECOVERY_FSTAB := $(LOCAL_PATH)/recovery.fstab
BOARD_HAS_NO_SELECT_BUTTON := true

# Screen: 480x800 (splash.img = 480*800*3 + 1024 bytes, kernel panel = WVGA), framebuffer default depth RGBA8888
DEVICE_RESOLUTION := 480x800
TW_THEME := portrait_hdpi
# if colours look swapped try "BGRA_8888", if the screen is garbage try "RGB_565"
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"
RECOVERY_GRAPHICS_USE_LINELENGTH := true
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 160

# Storage: microSD is mmcblk1 (msm_sdcc.1); no encryption on stock
TW_EXTERNAL_STORAGE_PATH := "/external_sd"
TW_EXTERNAL_STORAGE_MOUNT_POINT := "external_sd"
TW_INCLUDE_CRYPTO := false

# Recovery partition is 16 MiB (kernel 4.4 MB), so size is not a concern; keep the extras off anyway
TW_EXCLUDE_SUPERSU := true
TW_EXCLUDE_MTP := true
TW_NO_EXFAT := true
TW_NO_EXFAT_FUSE := true
TWRP_EVENT_LOGGING := false
BOARD_SUPPRESS_SECURE_ERASE := true
