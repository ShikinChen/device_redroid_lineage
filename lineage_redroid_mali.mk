# First locale is the default. Keep all inherited translations.
PRODUCT_LOCALES := zh_CN
PRODUCT_SYSTEM_PROPERTIES += persist.sys.timezone=Asia/Shanghai

$(call inherit-product, device/redroid/redroid_arm64.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_redroid_mali
PRODUCT_DEVICE := redroid_arm64
PRODUCT_BRAND := LineageOS
PRODUCT_MODEL := LineageOS 22.2 redroid Mali-G610
PRODUCT_PACKAGES += libGLES_mali vulkan.mali libgpudataproducer libdmabufheap.vendor libutilscallstack.vendor

# gpu_config.sh selects EGL and Vulkan before SurfaceFlinger starts.
# androidboot.redroid_gpu_mode takes precedence over this product default.
PRODUCT_VENDOR_PROPERTIES += ro.vendor.redroid.gpu_mode=host
