#!/bin/sh
# Run from Windows via:  adb shell < a14x_collect_info.sh   (no root needed for the props)
getprop ro.build.fingerprint
getprop ro.build.version.release
getprop ro.build.version.sdk
getprop ro.vendor.build.version.sdk
getprop ro.product.first_api_level
getprop ro.boot.bootloader
getprop ro.boot.em.model
getprop ro.csc.sales_code
getprop ro.boot.dynamic_partitions
getprop ro.boot.slot_suffix
