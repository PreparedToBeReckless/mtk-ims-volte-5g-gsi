# MediaTek IMS, VoLTE & 5G Fix for AOSP 16/17 GSIs (\2.1-action\)

**Author:** Reckless  
**Tested Device:** Motorola Moto G Power 2025 (\egas\, \XT2515-1\) running Infinity-X 4.3 GSI (Android 17) on Metro by T-Mobile (\310-260\).

## What It Does
- Mounts \com.mediatek.ims\ (\ImsService.apk\), MediaTek IMS framework JARs, and \privapp-permissions-com.mediatek.ims.xml\ systemlessly.
- Patches SELinux via \sepolicy.rule\ so \system_app\, \adio\, and \priv_app\ can bind MediaTek IMS services without \vc: denied\ failures.
- Configures MediaTek + AOSP VoLTE and RAT properties (\persist.radio.rat_on=combine\, \persist.vendor.mtk.volte.enable=1\).
- Includes a Magisk **Action** button (\ction.sh\) that applies \persist.radio.network_mode=23\ and cycles Airplane mode on demand to attach 5G NR and register IMS.

## Usage
1. Download \mtk-ims-magisk-v2.1-action.zip\ from **Releases**.
2. Open **Magisk -> Modules -> Install from storage**, flash the zip, and reboot.
3. After unlocking your PIN, tap **Action** on the module card in Magisk to attach 5G and register VoLTE/IMS.

## Credits
- Upstream MediaTek IMS proprietary binaries and permissions sourced from \xiaomi-mediatek-devs/android_vendor_mediatek_ims\.
