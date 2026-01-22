#!/bin/sh
wok=/data/adb/modules
if [[ ! -d "$wok/ngentouch_module" ]]; then
settings put global animator_duration_scale 1.0
settings put global transition_animation_scale 1.0
settings put global window_animation_scale 1.0
settings delete secure multi_press_timeout
settings delete secure long_press_timeout
settings delete global block_untrusted_touches
rm -rf /sdcard/NgenTouchUninstall.sh
echo "Done"
echo "Reboot Otomatis dalam 3 detik!"
sleep 3s
su -c reboot
else
echo
echo "Hapus modul yang di magisk terlebih dahulu!"
exit 1
fi