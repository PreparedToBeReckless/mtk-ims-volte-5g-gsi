#!/system/bin/sh
resetprop -n persist.sys.phh.ims.mtk true
resetprop -n persist.sys.phh.ims.floss false
resetprop -n persist.sys.phh.ims.aosp false
resetprop -n persist.vendor.ims_support 1
resetprop -n persist.vendor.volte_support 1
resetprop -n persist.vendor.mtk.volte.enable 1
resetprop -n persist.dbg.volte_avail_ovr 1
resetprop -n persist.dbg.ims_volte_enable 1
