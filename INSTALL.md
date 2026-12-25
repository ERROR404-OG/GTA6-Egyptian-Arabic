# تثبيت تعريب GTA VI بالمصري | Preview 31

## قبل ما تبدأ

هتحتاج Windows x64 وبورت لبنية Xbox Series 1.0.2.1 بيحمّل DLL من `mods`. ملفات التعريب والخطوط مع الحزمة. المثبّت بيستخدم Windows PowerShell 5.1 الموجود مع ويندوز. مفيش احتياج لـPython أو Git أو VISE عشان تركّب التعريب.

اقفل اللعبة واللانشر. حمّل [GTA6-Egyptian-Arabic-v2.4.0-Preview-31.zip](https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/releases/download/v2.4.0-preview.31/GTA6-Egyptian-Arabic-v2.4.0-Preview-31.zip)، وفك الضغط كله في فولدر منفصل عن اللعبة. سيب `Preview_Audit.json` وملفات المثبّت وفولدرات `mods` و`scripts` مع بعض. افتح **`Install_Egyptian_Arabic.bat`** أو اسحب فولدر البورت عليه.

## أختار أنهي فولدر؟

| البورت | اختار الفولدر اللي فيه |
| --- | --- |
| VODKA | `vodka.exe` حتى لو مفيش أي مودات سابقة |
| LARP أو LARPCity | `larp.exe` أو `larpcity.exe` |
| LarpMoreBetter | `larp-launcher.exe` وجواه `bin/larp.exe`. المود بيروح في `mods` الرئيسي والسكربت في `bin/scripts` لما ده مسار VISE |
| بورت تاني بيحمّل DLL | اختار جذر التحميل الصحيح. لو البرنامج و`mods` جوه `bin`، اختار `bin`. اكتب `YES` بس لو البورت بيحمّل DLL من الفولدر ده |

**LarpMoreBetter** لو `Clean Launch` مفعّل، المثبّت هيطلب إذنك عشان يغيّر `clean_launch` في قسم `[mods]` من `lmb.toml`. الموافقة بتسمح بتشغيل **كل المودات المفعّلة**. لو رافض، اختار N والمثبّت هيقف قبل ما ينسخ ملفات اللعبة. متحطش نسخة تانية من نفس DLL جوه `bin/mods`.

لو التثبيت نجح هتشوف `Installed and verified` أو `Already up to date`. شغّل البورت زي العادة. عشان تتأكد إن اللعبة استخدمت التعريب، راجع أحدث تشغيل في `mods/gta6_arabic_fr.log` ودور على `Arabic active` بعد ظهور النصوص.

## التحديث التلقائي

افتح نفس ملف الـBAT تاني واختار البورت. المثبّت بيسأل GitHub عن أحدث إصدار وقت الفتح بس. لو فيه إصدار أحدث متوافق بينزّل الـZIP الكامل مرة واحدة، وبيطابق حجم الملف وبصمة SHA-256 المنشورة وبصمات ملفات المود. بيستخدم النسخة المتحقّق منها تاني من `%LOCALAPPDATA%/ERROR404/GTA6-Egyptian-Arabic/Updates`، وبينسخ الملفات المختلفة بس. مش بيشغّل سكربت تثبيت جديد من التحميل. لو إصدار مستقبلي غيّر شكل الحزمة، استخدم المثبّت اللي نازل معاه.

المثبّتات الأقدم من Preview 31 محتاجة تحميل الحزمة الجديدة أول مرة. لو GitHub مش متاح، التثبيت يقدر يستخدم الملفات المحلية. لو التحقق فشل، العملية بتقف قبل تغيير ملفات البورت. المثبّت بيرفض الرجوع لإصدار أقدم لو فيه سجل تثبيت أحدث.

## الإعدادات

اقفل اللعبة وافتح `mods/gta6_arabic_fr.ini`. التحديث بيسيب إعداداتك زي ما هي.

| الاختيار | وظيفته |
| --- | --- |
| `enabled = true` | تشغيل المود |
| `subtitles_only = false` | واجهة وحوار بالمصري. اختار `true` للحوار بس |
| `font = cairo_comfort` | للخط التاني اختار `tajawal_comfort` |
| `gender_engine = auto` | التبديل محتاج مصدر موثوق للشخصية النشطة. لو مش متاح، اختار `male` لجيسون أو `female` للوسيا |

لو عندك VISE مع Luau، فعّل `arabic_gender_sync.luau` في فولدر السكربتات اللي المثبّت بيطبعه. من غير مصدر مزامنة، التبديل التلقائي بين الشخصيتين مش مضمون.

## تشغيل محلي أو إزالة

افتح PowerShell في فولدر الحزمة واختار أمر واحد حسب المطلوب.

```powershell
.\Install_Egyptian_Arabic.bat /offline
.\Install_Egyptian_Arabic.bat /uninstall
```

للتثبيت على بورت مخصص فيه فولدر `mods` جاهز، ده مثال بأمر مباشر. غيّر المسار حسب مكان البورت عندك.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install_Egyptian_Arabic.ps1 -PortPath "D:\Games\ExamplePort" -NativeModPort -CheckUpdates
```

كل تغيير بيتسجّل في `.gta6-egyptian-arabic-backups`. الإزالة بترجّع آخر نسخة قبل سلسلة التثبيت المسجّلة لو الملفات لسه مطابقة. لو قبلها كان فيه تعريب يدوي ممكن يرجع. أي ملف عدّلته بعد التثبيت بيتساب مكانه، بما فيه `lmb.toml`. متحذفش النسخ الاحتياطية لو محتاج الاسترجاع. المثبّت مبيغيّرش `settings.ini` أو `launcher-config.json` أو `F12Screenshot.exe`.

[نتائج الفحص](QA_v2.4.0_preview_31.md) · [الإبلاغ عن مشكلة](https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/issues/new/choose). في البلاغ اكتب البورت وإصداره ورسالة الخطأ، ومن غير بيانات شخصية.
