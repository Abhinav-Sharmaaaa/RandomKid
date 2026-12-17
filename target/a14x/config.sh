# Device configuration file for Galaxy A14 5G (a14x) - Exynos 1330 (s5e8535)
# STATUS: SCAFFOLD. Values marked FIXME must be read from the stock SM-A146B
# firmware / phone before the first build (see a14x_collect_info.sh).
TARGET_NAME="Galaxy A14 5G"
TARGET_CODENAME="a14x"
# Stock bootloader/AP on the phone: A146BXXSFDZI2 (SM-A146B, CSC INS); non-A/B, dynamic partitions
TARGET_FIRMWARE="SM-A146B/INS/350498051234567"
TARGET_EXTRA_FIRMWARES=()
# Vendor is API 33 (Android 13 vendor, like a53x with Android 12 vendor): needs vendor compat patches
TARGET_PLATFORM_SDK_VERSION=36
# Shipped with Android 13 (API 33)
TARGET_PRODUCT_SHIPPING_API_LEVEL=33
TARGET_BOARD_API_LEVEL=33

# Partitions - FIXME all sizes: `blockdev --getsize64 /dev/block/by-name/<name>` (needs root/recovery)
TARGET_BOOT_PARTITION_SIZE=0
TARGET_DTBO_PARTITION_SIZE=0
TARGET_VENDOR_BOOT_PARTITION_SIZE=0
TARGET_CACHE_PARTITION_SIZE=0

# Dynamic partitions - FIXME
TARGET_USE_DYNAMIC_PARTITIONS=true
TARGET_SUPER_PARTITION_SIZE=0
TARGET_SUPER_GROUP_NAME="group_basic"
TARGET_GROUP_BASIC_SIZE=0

# OS
TARGET_OS_SINGLE_SYSTEM_IMAGE="essi"
TARGET_OS_BUILD_SYSTEM_EXT_PARTITION=false

# SEC Product Feature (values taken from your ReCoreUI a14x.sh)
TARGET_AUDIO_SUPPORT_DUAL_SPEAKER=false
TARGET_COMMON_SUPPORT_EMBEDDED_SIM=false
TARGET_COMMON_CONFIG_MDNIE_MODE="0"
TARGET_DVFSAPP_CONFIG_SSRM_POLICY_FILENAME="siop_a14x_s5e8535"
TARGET_FINGERPRINT_CONFIG_SENSOR="capacitive_powerkey_phone"
TARGET_LCD_CONFIG_CONTROL_AUTO_BRIGHTNESS="2"
TARGET_LCD_CONFIG_HFR_DEFAULT_REFRESH_RATE="90"
TARGET_LCD_CONFIG_HFR_MODE="2"
TARGET_LCD_CONFIG_HFR_SUPPORTED_REFRESH_RATE="60,90"
TARGET_LCD_SUPPORT_MDNIE_HW=false
# FIXME: remaining TARGET_* feature keys (audio/bluetooth/camera/wlan/ril) must be
# diffed against the stock A146B floating_feature.xml; a53x/config.sh lists every key.
