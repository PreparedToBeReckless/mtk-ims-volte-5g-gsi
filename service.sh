#!/system/bin/sh
sleep 25

# Disable competing IMS packages/overlays so only MediaTek IMS binds
pm disable-user --user 0 com.langsdorff.flossims 2>/dev/null
cmd overlay disable com.langsdorff.overlay.ims 2>/dev/null
cmd overlay disable com.langsdorff.overlay.ims_telephony 2>/dev/null
cmd overlay disable me.phh.treble.overlay.flossims_telephony 2>/dev/null
cmd overlay disable me.phh.treble.overlay.cafims_telephony 2>/dev/null
cmd overlay disable me.phh.treble.overlay.slsiims_telephony 2>/dev/null
cmd overlay disable me.phh.treble.overlay.sprdims_telephony 2>/dev/null
cmd overlay disable me.phh.treble.overlay.hwims_telephony 2>/dev/null

# Enable Phh's built-in MediaTek IMS telephony overlay (sets config_ims_mmtel_package_override_string)
cmd overlay enable --user 0 me.phh.treble.overlay.mtkims_telephony 2>/dev/null
cmd overlay set-priority me.phh.treble.overlay.mtkims_telephony highest 2>/dev/null

# Grant critical runtime/privileged permissions to com.mediatek.ims
for perm in \
  android.permission.READ_PHONE_STATE \
  android.permission.MODIFY_PHONE_STATE \
  android.permission.ACCESS_FINE_LOCATION \
  android.permission.ACCESS_COARSE_LOCATION \
  android.permission.READ_PRIVILEGED_PHONE_STATE \
  android.permission.CONNECTIVITY_INTERNAL \
  android.permission.NETWORK_STACK; do
  pm grant com.mediatek.ims $perm 2>/dev/null
done

# Ensure battery optimization never kills com.mediatek.ims
dumpsys deviceidle whitelist +com.mediatek.ims 2>/dev/null

# Force CarrierConfig VoLTE booleans via cmd phone if supported
cmd phone cc set-value -p com.android.phone carrier_volte_available_bool true 2>/dev/null
cmd phone cc set-value -p com.android.phone carrier_vt_available_bool true 2>/dev/null
cmd phone cc set-value -p com.android.phone carrier_wfc_ims_available_bool true 2>/dev/null
cmd phone cc set-value -p com.android.phone editable_enhanced_4g_lte_bool true 2>/dev/null
cmd phone cc set-value -p com.android.phone enhanced_4g_lte_on_by_default_bool true 2>/dev/null

# Kick IMS registration cleanly
killall com.mediatek.ims 2>/dev/null
sleep 2
killall com.android.phone 2>/dev/null
