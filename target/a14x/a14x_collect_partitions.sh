#!/bin/sh
# adb shell < a14x_collect_partitions.sh   (works without root on most builds)
echo "== by-name =="
ls -l /dev/block/by-name/ 2>/dev/null | grep -E " (super|boot|dtbo|vendor_boot|vbmeta|cache|userdata) "
echo "== /proc/partitions (1 KiB blocks) =="
cat /proc/partitions
