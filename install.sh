SKIPMOUNT=false
PROPFILE=false
POSTFSDATA=false
LATESTARTSERVICE=true

REPLACE="
"

ui_print ""
ui_print "░█▀█░█▀▀░█▀▀░█▀█░▀█▀░█▀█░█░█░█▀▀░█░█
░█░█░█░█░█▀▀░█░█░░█░░█░█░█░█░█░░░█▀█
░▀░▀░▀▀▀░▀▀▀░▀░▀░░▀░░▀▀▀░▀▀▀░▀▀▀░▀░▀"
ui_print "___________________________________________"
ui_print "         Feel The Smoothess       "
sleep 2s
ui_print ""
ui_print " Device -> $(getprop ro.product.system.device)"
sleep 1s
ui_print " Kernel -> $(uname -r)"
sleep 1s
ui_print " ROM -> $(getprop ro.nad.version)"
sleep 1s
ui_print " Brand -> $(getprop ro.product.system.brand)"
sleep 4s
ui_print ""
unzip -o "$ZIPFILE" 'service.sh' -d $MODPATH >&2
unzip -o "$ZIPFILE" 'system/*' -d $MODPATH >&2
unzip -o "$ZIPFILE" 'NgenTouchUninstall.sh' -d /sdcard >&2
set_perm_recursive $MODPATH 0 0 0777 0777