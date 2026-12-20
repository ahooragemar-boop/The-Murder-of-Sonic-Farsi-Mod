ماد فارسی The Murder of Sonic the Hedgehog - Team Mr.s0mic
===========================================================

نسخه عمومی 2.1.0 - Hardened Public Release
Build: PUBLIC_HARDENED_v2.1.0
Build-ID: 9ed36efe-f346-4293-9a62-e79b4f4e81b0
تاریخ ساخت: 2026-12-20

این نسخه برای انتشار عمومی آماده شده و برای نصب به Python، pip یا اینترنت نیاز ندارد.
پلاگین Runtime به صورت کامپایل‌شده (DLL) همراه بسته است و داده‌های فارسی (داستان، ترجمه‌ها و لوگو) به شکل رمزنگاری‌شده داخل همان DLL قرار دارند.

روش نصب برای کاربر معمولی:
1) بازی را از Steam نصب کن.
2) اگر قبلاً ماد نصب کرده بودی، از Steam گزینه Verify integrity را بزن.
3) بازی و Steam را کامل ببند.
4) فایل ZIP ماد را Extract کن.
5) RUN_INSTALL.bat را اجرا کن.
6) گزینه 1 را بزن: نصب ماد فارسی.
7) بعد از نصب، بازی را اجرا کن.

گزینه‌های نصب‌کننده:
1) نصب ماد فارسی
2) بررسی وضعیت نصب / ساخت لاگ عیب‌یابی
3) حذف ماد
4) پاک‌سازی ماد + باز کردن Steam Verify
5) ساخت گزارش تست برای ارسال
6) باز کردن راهنما
7) خروج

ساختار بسته:
- RUN_INSTALL.bat و INSTALLER_UI.ps1: منوی نصب
- INSTALL_MOD.ps1: نصب ماد (کپی پلاگین کامپایل‌شده و BepInEx؛ بدون کامپایل در زمان نصب)
- CHECK_STATUS.ps1 / UNINSTALL_MOD.ps1 / CLEAN_AND_VERIFY.ps1 / COLLECT_TEST_REPORT.ps1: ابزارهای کمکی
- BepInExPack/: BepInEx آماده + پلاگین FarsiMod (FarsiRuntimePlugin.dll) + فونت Vazirmatn
- licenses/: متن لایسنس کتابخانه‌های همراه و فونت
- LICENSE_FA_EN.txt: شرایط استفاده و بازنشر
- NOTICE_DO_NOT_REPACKAGE.txt و CREDITS_TEAM_MR_S0MIC.txt: اعتبار و هشدار بازنشر
- MOD_MANIFEST_MR_S0MIC.json: هش SHA-256 فایل‌های بسته (برای بررسی سلامت بسته)

اصلاح جزئی این نسخه:
- دیالوگ Rouge در واگن کازینو که انگلیسی مانده بود اضافه شد:
  My my, talk about a warm welcome. Quick to the point, aren’t you darling?
  → به‌به، عجب استقبال گرمی. چه زود می‌ری سر اصل مطلب، عزیزم؟

ویژگی‌های مهم:
- بدون نیاز به Python
- بدون نیاز به pip
- بدون نیاز به اینترنت برای نصب ماد
- بدون نیاز به کامپایلر در زمان نصب (پلاگین از قبل کامپایل شده است)
- نصب BepInEx به صورت آماده
- story فارسی از طریق Runtime به Ink تزریق می‌شود
- UI، فونت، توضیح آیتم‌ها و لوگو در Runtime اعمال می‌شوند
- فایل‌های اصلی Unity مثل level0 و defaultgroup به شکل خطرناک پچ نمی‌شوند
- دکمه Start / New Game باید سالم بماند
- داستان فارسی، ترجمه‌ها و لوگو رمزنگاری‌شده و داخل DLL جاسازی شده‌اند؛ به صورت فایل متنی یا تصویری ساده در بسته یا پوشه بازی وجود ندارند

حالت امن:
Static UI Patch = OFF
Static Logo Patch = OFF
Static Story Patch = OFF
Runtime Story = ON
Runtime UI = ON
Runtime Logo = ON
Runtime Font = ON

لوگو:
- لوگوی جدید به صورت رمزنگاری‌شده داخل DLL قرار دارد.
- در Runtime جایگزین لوگوی اصلی می‌شود.
- اندازه لوگو ثابت است و با گذشت زمان بزرگ‌تر نمی‌شود.

توضیح آیتم‌ها و UI:
- ترجمه‌های UI و توضیحات آیتم‌ها در Runtime اعمال می‌شوند.
- داده‌های مرجع سازنده (CSV) در بسته عمومی قرار ندارند.

حذف ماد:
- RUN_INSTALL.bat را اجرا کن.
- گزینه 3 را بزن.
- برای برگشت کامل story به انگلیسی، Steam Verify بزن.

اگر مشکلی بود:
- گزینه 2 را اجرا کن.
- فایل‌های install_log.txt و check_install_status_log.txt را بفرست.
- اگر BepInEx/LogOutput.log ساخته شده بود، آن را هم بفرست.

برای تستر:
- بعد از یک دور کامل بازی، گزینه 5 را بزن.
- گزارش ساخته‌شده روی Desktop را برای سازنده بفرست.

اعتبار و لایسنس:
- Team Mr.s0mic
- فارسی‌سازی و بسته‌بندی توسط تیم Mr.s0mic
- این ماد غیررسمی و رایگان است. برای استفاده باید نسخه قانونی بازی را داشته باشید.
- Sonic و The Murder of Sonic the Hedgehog متعلق به SEGA است.
- شرایط استفاده و بازنشر در LICENSE_FA_EN.txt آمده است.
- کتابخانه‌های همراه (BepInEx، UnityDoorstop، HarmonyX، MonoMod، Mono.Cecil) و فونت Vazirmatn لایسنس خودشان را دارند؛ متن لایسنس‌ها در پوشه licenses قرار دارد.
- این بسته را فقط از صفحه رسمی Team Mr.s0mic دریافت کنید.
