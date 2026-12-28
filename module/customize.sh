#!/system/bin/sh
# HyperOS Leica Camera for Xiaomi 12 (cupid) - by Ahmet033
# Module skeleton based on the Xiaomi 12 (cupid) MIUI/Leica camera module by Joshabys & joaovti.
ui_print "******************************************"
ui_print "*   HyperOS Leica Camera - Xiaomi 12     *"
ui_print "*     cupid  |  beta  |  by Ahmet033     *"
ui_print "******************************************"

DEVICE=$(getprop ro.product.device)
MODEL=$(getprop ro.product.model)
ui_print "- Device detected: $MODEL ($DEVICE), Android $(getprop ro.build.version.release)"

if [ "$DEVICE" != "cupid" ] && [ "$(getprop ro.build.product)" != "cupid" ] && [ "$(getprop ro.product.vendor.device)" != "cupid" ]; then
    abort "! This module is only for Xiaomi 12 (cupid)."
fi

for M in cupid-miuicamera cupid-hyperos-leica-test zeus-hyperos-leica-camera; do
    if [ -d /data/adb/modules/$M ] && [ ! -f /data/adb/modules/$M/remove ] && [ ! -f /data/adb/modules/$M/disable ]; then
        abort "! Disable or remove the '$M' module first, then reboot."
    fi
done

# A ROM that already has this camera built in does not need the module.
if unzip -l /system/priv-app/MiuiCamera/MiuiCamera.apk 2>/dev/null | grep -q 'assets/diyafram/'; then
    abort "! This ROM already includes this camera, the module is not needed."
fi

# An updated camera APK in /data is signed with another key and would hide this one.
if pm path com.android.camera 2>/dev/null | grep -q '^package:/data/app/'; then
    abort "! Open Settings > Apps > Camera > menu > Uninstall updates first, then install again."
fi

ui_print "- Configuring standalone OverlayFS mount..."
touch "$MODPATH/skip_mount"
touch "$MODPATH/skip_mountify"
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/global_mount.sh" 0 0 0755

ui_print "- Setting file permissions..."
set_perm_recursive "$MODPATH/system/priv-app/LeicaMiuiCamera" 0 0 0755 0644
set_perm_recursive "$MODPATH/system/lib64" 0 0 0755 0644
set_perm_recursive "$MODPATH/system/etc" 0 0 0755 0644
rm -f "$MODPATH/system/etc/public.libraries.txt" 2>/dev/null

set_perm "$MODPATH/action.sh" 0 0 0755
ui_print "- Clearing Android package cache (rebuilt on next boot)..."
rm -rf /data/system/package_cache/* 2>/dev/null

ui_print "- Clearing old compiled code of the camera..."
rm -f /data/dalvik-cache/arm64/system@priv-app@MiuiCamera@* /data/dalvik-cache/arm64/system@priv-app@LeicaMiuiCamera@* 2>/dev/null
ui_print "- Clearing old camera cache..."
rm -rf /data/data/com.android.camera/cache 2>/dev/null
rm -rf /data/data/com.android.camera/code_cache 2>/dev/null

ui_print "=========================================="
ui_print " Installed. Reboot to use the camera."
ui_print " Problem? Disable the module and reboot."
ui_print "=========================================="
