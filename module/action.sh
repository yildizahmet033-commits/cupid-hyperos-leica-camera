#!/system/bin/sh
# Collects camera logs for the developer. Run right after the problem happens.
O=/sdcard/Download/leica-cupid-log.txt
{
 echo "== device"; getprop ro.product.device; getprop ro.build.version.release; getprop ro.build.display.id; getprop ro.vendor.build.version.incremental; uname -r; getenforce
 echo "== package"; pm path com.android.camera; dumpsys package com.android.camera | grep -E 'versionName|codePath|signatures'
 echo "== mount"; dmesg | grep leicacam; mount | grep -E '/system/(priv-app|lib64|etc) '
 echo "== files root"; ls -lR /system/priv-app/MiuiCamera /system/priv-app/LeicaMiuiCamera; ls -l /data/dalvik-cache/arm64 | grep -i miuicamera
 echo "== files seen by apps"; Z=$(pidof com.android.systemui | cut -d' ' -f1); ls -l /proc/$Z/root/system/priv-app/LeicaMiuiCamera /proc/$Z/root/system/priv-app/MiuiCamera; grep -E ' /system/priv-app ' /proc/$Z/mountinfo
 echo "== module"; grep -E "^version" ${0%/*}/module.prop; sha256sum ${0%/*}/system/priv-app/LeicaMiuiCamera/LeicaMiuiCamera.apk /system/priv-app/LeicaMiuiCamera/LeicaMiuiCamera.apk; P=$(pidof com.android.camera | cut -d" " -f1); [ -n "$P" ] && sha256sum /proc/$P/root/system/priv-app/LeicaMiuiCamera/LeicaMiuiCamera.apk; ps -AZ | grep com.android.camera; pm list packages -d | grep -i camera; getprop | grep -E "miui|camera.privapp|aux.packagelist"
 echo "== color shim"; for f in /vendor/lib64/*camximageformatutils*; do echo "$f $(grep -c GetFormat $f)"; done
 echo "== lenses"; dumpsys media.camera | grep -E "availableFocalLengths|sensor.info.physicalSize" -A1
 echo "== tags"; dumpsys media.camera | grep -iE "stylizationType|focalLength35mm" | head
 echo "== crash"; logcat -b crash -d | grep -A40 'com.android.camera' | tail -150
 echo "== denials"; dmesg | grep 'avc: *denied' | grep -iE 'camera|priv_app' | tail -40
 echo "== ids"; dumpsys media.camera | grep -iE 'Device version|Camera ID|zoomRatioRange|availableMaxDigitalZoom' -A1 | head -60
} > $O 2>&1
echo "Saved: $O"
