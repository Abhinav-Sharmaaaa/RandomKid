if [[ "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_CONFIG_CHIP_VENDOR")" == "0" ]]; then
    LOG "\033[0;33m! Nothing to do\033[0m"
    return 0
fi

if [ ! "$(GET_FLOATING_FEATURE_CONFIG "SEC_FLOATING_FEATURE_FMRADIO_SUPPORT_EXTERNAL_RADIO_CHIPSET")" ]; then
    if [ ! -f "$WORK_DIR/system/system/lib64/libfmradio_jni.so" ]; then
        # The source firmware has no FM Radio, so try the target (stock) firmware
        _FM_FW_PATH="$FW_DIR/$(cut -d "/" -f 1 -s <<< "$TARGET_FIRMWARE")_$(cut -d "/" -f 2 -s <<< "$TARGET_FIRMWARE")/system/system"
        if [ -f "$_FM_FW_PATH/lib64/libfmradio_jni.so" ]; then
            ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib64/libfmradio_jni.so" 0 0 644 "u:object_r:system_lib_file:s0"
            if [ -f "$_FM_FW_PATH/lib/libfmradio_jni.so" ]; then
                ADD_TO_WORK_DIR "$TARGET_FIRMWARE" "system" "system/lib/libfmradio_jni.so" 0 0 644 "u:object_r:system_lib_file:s0"
            fi
            unset _FM_FW_PATH
        else
            unset _FM_FW_PATH
            LOGW "\"libfmradio_jni.so\" is missing in both source and target firmware. Skipping FM Radio"
            return 0
        fi
    fi
fi

ADD_TO_WORK_DIR "m44xktt" "system" "system/etc/permissions/com.samsung.wrappers.libFmRadioImpl.FmRadio.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m44xktt" "system" "system/etc/permissions/privapp-permissions-com.sec.android.app.fm.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m44xktt" "system" "system/etc/permissions/signature-permissions-com.sec.android.app.fm.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m44xktt" "system" "system/etc/sysconfig/preinstalled-packages-com.sec.android.app.fm.xml" 0 0 644 "u:object_r:system_file:s0"
ADD_TO_WORK_DIR "m44xktt" "system" "system/framework/samsungfmradiolib.jar" 0 0 644 "u:object_r:system_file:s0"
LOG "- Downloading latest FM Radio app"
DOWNLOAD_FILE "$(GET_GALAXY_STORE_DOWNLOAD_URL "com.sec.android.app.fm")" \
    "$WORK_DIR/system/system/priv-app/HybridRadio/HybridRadio.apk"
SET_METADATA "system" "system/priv-app/HybridRadio" 0 0 755 "u:object_r:system_file:s0"
SET_METADATA "system" "system/priv-app/HybridRadio/HybridRadio.apk" 0 0 644 "u:object_r:system_file:s0"
