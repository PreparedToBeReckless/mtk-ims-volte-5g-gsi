#!/system/bin/sh
echo "Applying 5G / NR radio flags..."
resetprop -n persist.radio.rat_on combine
resetprop -n persist.radio.network_mode 23

echo "Cycling airplane mode to attach 5G & register IMS..."
cmd connectivity airplane-mode enable
sleep 5
cmd connectivity airplane-mode disable
sleep 10

echo "Done. Check status bar and *#*#4636#*#*."
