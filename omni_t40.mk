$(call inherit-product, $(SRC_TARGET_DIR)/product/embedded.mk)
$(call inherit-product, vendor/omni/config/common.mk)

PRODUCT_COPY_FILES += \
    device/zte/t40/kernel/zImage:kernel \
    device/zte/t40/init.recovery.qcom.rc:recovery/root/init.recovery.qcom.rc \
    device/zte/t40/twrp.fstab:recovery/root/etc/twrp.fstab

PRODUCT_NAME := omni_t40
PRODUCT_DEVICE := t40
PRODUCT_BRAND := ZTE
PRODUCT_MODEL := TURKCELL T40
PRODUCT_MANUFACTURER := ZTE
