<div dir="rtl">

# The Murder of Sonic the Hedgehog — ماد فارسی | Team Mr.s0mic & Team Sonic Nexus

فارسی‌سازی غیررسمی و رایگان بازی **The Murder of Sonic the Hedgehog** برای ویندوز (نسخه Steam).

- **نسخه:** `2.1.0` (Hardened Public Release)
- **Build:** `PUBLIC_HARDENED_v2.1.0`
- **Build-ID:** `9ed36efe-f346-4293-9a62-e79b4f4e81b0`
- **سازنده:** Team Mr.s0mic

> این پروژه غیررسمی و طرفدارساز است و هیچ وابستگی به SEGA یا سازندگان بازی ندارد. Sonic و The Murder of Sonic the Hedgehog متعلق به SEGA هستند. برای استفاده باید نسخه قانونی بازی را داشته باشید.

## دانلود

- فایل نهایی: [Releases](../../releases/latest) — فایل `The_Murder_of_Sonic_Farsi_Mod_MrS0mic_v2.1.0.zip`
- همان فایل در ریشه مخزن هم قرار دارد: [`The_Murder_of_Sonic_Farsi_Mod_MrS0mic_v2.1.0.zip`](The_Murder_of_Sonic_Farsi_Mod_MrS0mic_v2.1.0.zip)
- **SHA-256:**
  ```text
  cd1eaa6b0141c1af7ce54439cf224986531327652b2c8dff112dc4fc14c8a810
  ```
  برای بررسی در PowerShell:
  ```powershell
  Get-FileHash .\The_Murder_of_Sonic_Farsi_Mod_MrS0mic_v2.1.0.zip -Algorithm SHA256
  ```

## نصب

1. بازی را از Steam نصب کن (App ID: `2324650`).
2. اگر قبلاً ماد نصب کرده بودی، از Steam گزینه **Verify integrity of game files** را بزن.
3. بازی و Steam را کامل ببند.
4. فایل ZIP را Extract کن (روی فایل کلیک راست → Extract All).
5. `RUN_INSTALL.bat` را اجرا کن.
6. گزینهٔ **1** را بزن: نصب ماد فارسی.
7. بازی را اجرا کن.

نیازی به Python، pip، اینترنت یا کامپایلر نیست. پلاگین از قبل کامپایل شده است.

### گزینه‌های نصب‌کننده

| گزینه | کار |
|---|---|
| 1 | نصب / به‌روزرسانی ماد فارسی |
| 2 | بررسی وضعیت نصب / ساخت لاگ عیب‌یابی |
| 3 | حذف ماد |
| 4 | پاک‌سازی ماد + باز کردن Steam Verify |
| 5 | ساخت گزارش تست برای ارسال |
| 6 | باز کردن راهنما |
| 7 | خروج |

### حذف ماد

`RUN_INSTALL.bat` → گزینهٔ **3**. برای برگشت کامل متن داستان به انگلیسی، بعد از حذف ماد از Steam هم Verify integrity بزن.

## امکانات

- ترجمهٔ کامل داستان، دیالوگ‌ها، منوها و توضیح آیتم‌ها به فارسی
- فونت فارسی Vazirmatn
- لوگوی فارسی منوی اصلی با نشان Team Mr.s0mic
- بدون پچ خطرناک فایل‌های اصلی Unity (مثل `level0` و `defaultgroup`)؛ همه‌چیز در Runtime اعمال می‌شود
- دکمهٔ Start / New Game سالم می‌ماند
- سازگار با Windows PowerShell 5.1 (ویندوزهای قدیمی‌تر)

## محتویات این مخزن

- `The_Murder_of_Sonic_Farsi_Mod_MrS0mic_v2.1.0.zip` — بستهٔ نهایی آمادهٔ نصب
- `*.sha256.txt` — هش SHA-256 فایل ZIP
- `package/` — همان محتوای ZIP به صورت Extract شده (برای مشاهده و بررسی قبل از اجرا)
- `LICENSE` — شرایط استفاده و بازنشر
- `RELEASE_NOTES_FA.txt` — یادداشت انتشار
- `FILES_TO_UPLOAD.txt` — فهرست فایل‌های مجاز برای انتشار عمومی
- `SHA256SUMS.txt` — هش SHA-256 همهٔ فایل‌های این مخزن

## امنیت و اعتبار

- پلاگین Runtime فقط به صورت کامپایل‌شده (`FarsiRuntimePlugin.dll`) منتشر می‌شود؛ سورس C# و کامپایلر Roslyn در بستهٔ عمومی نیستند.
- داستان فارسی، ترجمه‌های UI و لوگو به صورت رمزنگاری‌شده (AES-256-CBC + HMAC-SHA256) داخل DLL جاسازی شده‌اند و به صورت فایل متنی یا تصویری ساده در بسته وجود ندارند.
- Build-ID در DLL، فایل‌های اعتبار، نصب‌کننده و manifest ثبت شده است.
- `MOD_MANIFEST_MR_S0MIC.json` داخل بسته، هش SHA-256 تمام فایل‌های بسته (به‌جز خودش) را دارد.
- همهٔ اسکریپت‌های نصب قابل مشاهده هستند و هیچ ارتباط شبکه‌ای یا کد مخفی ندارند.

## لایسنس و اعتبار

- فارسی‌سازی، پلاگین، نصب‌کننده، لوگو و مستندات: **Team Mr.s0mic** — شرایط استفاده و بازنشر در فایل [`LICENSE`](LICENSE) آمده است.
- استفادهٔ شخصی آزاد است. بازنشر فقط به صورت کامل و بدون تغییر، رایگان و با ذکر نام Team Mr.s0mic و همراه با فایل‌های `LICENSE`، `CREDITS` و `NOTICE` مجاز است.
- فروش بسته یا محتوای ترجمه، حذف نام تیم/لوگو/Build-ID و بازنشر نسخهٔ تغییرداده‌شده یا بازبسته‌بندی‌شده بدون اجازهٔ کتبی سازنده مجاز نیست.
- استفاده از ترجمهٔ فارسی، داستان فارسی یا لوگو در پروژه‌های دیگر بدون اجازهٔ کتبی سازنده مجاز نیست.
- کتابخانه‌های شخص ثالث همراه بسته (BepInEx، UnityDoorstop، HarmonyX، MonoMod، Mono.Cecil) و فونت Vazirmatn لایسنس‌های خودشان را دارند؛ متن آن‌ها در پوشهٔ `package/licenses/` قرار دارد.

## گزارش مشکل

اگر به مشکل خوردی، در بخش Issues همین مخزن با این اطلاعات گزارش بده:

- نسخهٔ ویندوز و مشخصات سیستم
- خروجی گزینهٔ **2** (فایل‌های `install_log.txt`، `check_install_status_log.txt` و در صورت وجود `BepInEx\LogOutput.log`)
- توضیح مشکل و محل دقیق آن در بازی

لطفاً اطلاعات شخصی یا مسیرهای حساس کامپیوترت را در گزارش عمومی قرار نده.

</div>

---

## English (short)

Unofficial, free Persian (Farsi) localization mod for **The Murder of Sonic the Hedgehog** (Steam, Windows). Not affiliated with or endorsed by SEGA. Sonic and The Murder of Sonic the Hedgehog are properties of SEGA; you must own a legal copy of the game.

**Download:** see [Releases](../../releases/latest) or the ZIP in this repository. **SHA-256:** `cd1eaa6b0141c1af7ce54439cf224986531327652b2c8dff112dc4fc14c8a810`

**Install:** extract the ZIP, run `RUN_INSTALL.bat`, choose option 1. No Python, no compiler and no internet connection required. To uninstall: run `RUN_INSTALL.bat`, choose option 3, then verify the game files in Steam.

**Credits & license:** localization and packaging by **Team Mr.s0mic**. Personal use is allowed. Redistribution is only allowed for the complete, unmodified, free package with the Team Mr.s0mic credit and the `LICENSE`, `CREDITS` and `NOTICE` files included. Selling, removing credits/logo/Build-ID, repackaging or reusing the Persian translation/story/logo in other projects without written permission is not allowed. See [`LICENSE`](LICENSE). Third-party components (BepInEx, UnityDoorstop, HarmonyX, MonoMod, Mono.Cecil, Vazirmatn font) remain under their own licenses in `package/licenses/`.

## Acknowledgments

[Arena.ai](https://arena.ai/) ([GitHub organization](https://github.com/lmarena)) and [OpenCode](https://opencode.ai/) ([GitHub project](https://github.com/anomalyco/opencode)) made substantial contributions to the development and release preparation of this project through AI assistance. Team Mr.s0mic retains responsibility for the final release.
