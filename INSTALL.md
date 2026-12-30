# تثبيت تعريب GTA VI بالمصري | Preview 33

## قبل ما تبدأ

هتحتاج Windows x64 وبورت لبنية Xbox Series 1.0.2.1 بيحمّل DLL من `mods`. ملفات التعريب والخطوط مع الحزمة. المثبّت بيستخدم Windows PowerShell 5.1 الموجود مع ويندوز. مفيش احتياج لـPython أو Git أو VISE عشان تركّب التعريب.

اقفل اللعبة واللانشر. فك ضغط [GTA6-Egyptian-Arabic-v2.4.0-Preview-33.zip](https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/releases/download/v2.4.0-preview.33/GTA6-Egyptian-Arabic-v2.4.0-Preview-33.zip) كله في فولدر منفصل عن اللعبة. سيب `Preview_Audit.json` وملفات المثبّت وفولدرات `mods` و`scripts` مع بعض. افتح **`Install_Egyptian_Arabic.bat`** أو اسحب فولدر البورت عليه.

## لو عندك أكتر من بورت

افتح PowerShell في فولدر الحزمة. الأمر الأول بيفحص كل فولدر مباشر من غير أي تعديل. التاني اختياري وبيثبّت النسخة المحلية على **كل** هدف `Ready`، وبيحتفظ لكل واحد بإعداداته ونسخه الاحتياطية. غيّر المسار لو البورتات عندك في مكان تاني.

```powershell
.\Install_Egyptian_Arabic.bat /scan "D:\Games\ports"
.\Install_Egyptian_Arabic.bat /installall "D:\Games\ports"
```

`Ready` معناه إن المثبّت اتعرف على شكل البورت. `LastLog` بيصف آخر تشغيل مسجّل ورقم نسخته. `Blocked` معاه السبب، و`Skipped` للمجلدات غير المستهدفة. كود الخروج 2 في التثبيت الجماعي معناه إن فيه هدف متعطل، أو فشل تثبيت، أو مفيش هدف جاهز. التثبيت الجماعي مش بيشغّل البورتات ومش بيغيّر Clean Launch. للتقرير الآلي استخدم `-ScanPorts "D:\Games\ports" -Json` مع ملف PowerShell.

## فحص Suspect Native المثبّت

شغّل `.\Install_Egyptian_Arabic.bat /suspectnative` أو استخدم الأمر ده عشان تطلع تقرير JSON:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install_Egyptian_Arabic.ps1 -ScanSuspectNative -Json
```

الفحص بيقرأ إعدادات `%LOCALAPPDATA%\Suspect` وبيطابق إصدار Native ‏v3.2.0 مع آخر سجل تشغيل وبصمة برنامج البدء. `EntryPoint` هو برنامج البدء المثبّت و`Runtime` هو الملف الداخلي اللي أنشأه البورت. رقم `selected` في اللانشر خاص بـClassic. حالة `Detected` بتأكد مسارات التثبيت بس. الأمر مبيشغّلش اللعبة ومبيجهزش شادرز ومبيكتبش ملفات في البورت. لو البيانات ناقصة أو متعارضة، كود الخروج 2. النسخة دي مستبعدة من التثبيت الجماعي والتشغيل المباشر بالمثبّت.

## أختار أنهي فولدر؟

| البورت | اختار الفولدر اللي فيه |
| --- | --- |
| VODKA | `vodka.exe` حتى لو مفيش أي مودات سابقة |
| VODKA Continued، Tequila، Whiskey، Kovak، Suspect | الفولدر اللي فيه البرنامج واللانشر مع بعض |
| AMER، Clancy، Jaxe | الفولدر الرئيسي اللي فيه اللانشر و`bin`. المود في `mods` الرئيسي، والسكريبت بيتبع مكان VISE |
| Coroq، Kelvaroq | فولدر اللانشر اللي جواه `native`. بعد التثبيت اتبع خطوة الربط تحت الجدول |
| LARP أو LARPCity | `larp.exe` أو `larpcity.exe` |
| LarpMoreBetter المباشر 0.9.1 | `larp.exe` ومعاه `larp-launcher.exe` أو `larp-manifest.json` في نفس الفولدر |
| LarpMoreBetter بتخطيط `bin` | الفولدر الرئيسي اللي جواه `bin/larp.exe` |
| بورت تاني بيحمّل DLL | اختار جذر التحميل الصحيح. لو البرنامج و`mods` جوه `bin`، اختار `bin`. اكتب `YES` بس لو البورت بيحمّل DLL من الفولدر ده |

**Coroq وKelvaroq:** من صفحة GTA VI افتح Mods وفعّل **This game's own list**. أضف `mods\gta6_arabic_fr.dll` من فولدر اللانشر كـ **Script hook** في مكانه. في Coroq الاختيار ممكن يظهر تحت **Add a mod**. متنسخش الملف لقائمة المودات العامة. لازم الـDLL يفضل جنب `arabic_data` وملف الإعدادات. قبل الإزالة شيل الربط من القائمة.

**تشغيل مباشر:** بعد التثبيت تقدر تشغّل جلسة بالتعريب من غير ما تعدّل قوائم اللانشر. غيّر مسار البورت واللعبة، وشغّل الأمر ده من فولدر الحزمة. التشغيل المباشر بيستخدم محرك البورت، وممكن إعداداته وملف الحفظ المختار يختلفوا عن اللانشر. اختار `series-x` بدل `series-s` لو محتاج. الأمر بيتحقق من بصمة ملف اللعبة والحمولة قبل التشغيل. شغّل LarpMoreBetter من اللانشر بتاعه.

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\Install_Egyptian_Arabic.ps1 -PortPath "D:\Games\ports\COROQ" -PlayTitle "D:\Games\grand theft auto vi\Game" -ConsoleModel series-s
```

**Tequila وClancy وSuspect وVODKA Continued:** اختار Classic. الأمر `-PlayTitle` بيشغّل المسار الكلاسيكي لجلسة واحدة. وضع Native التجريبي ممكن يعطّل التعريب أو يحمّل النص من غير الخط. لو ظهر `Arabic active` راجع كمان إن سجل الخط وصل لـ`15/15`.

**Yotikz:** دعم المودات بدأ من 3.0. اختار فولدر `Yotikz.exe` اللي جواه `bin/yotikz.exe`. المثبّت بيفحص وجود دعم المودات في المحرك، وبيحط التعريب في `mods` جنب اللانشر. نسخة 2.9 القديمة معندهاش الدعم ده. استخدم [إصدار فيه تبويب Mods](https://github.com/Kosko4578/yotikz/releases/tag/v4.6.1) في فولدر منفصل. لو `YOTIKZ_NO_MODS` أو `LARP_NO_MODS` قيمته `1`، التثبيت هيقف.

**SixM:** لانشر أونلاين ليه بروفايلات منفصلة؛ اختار البورت المستقل للعب الفردي.

**LarpMoreBetter:** المود بيروح في `mods` الرئيسي. لو `vise_core.dll` موجود في `bin`، سكربت المزامنة بيروح في `bin/scripts`. متحطش نسخة تانية من نفس DLL جوه `bin/mods`. لو `LARP_NO_MODS=1`، المثبّت هيوقف التثبيت.

لو `Clean Launch` مفعّل، المثبّت هيطلب إذنك عشان يغيّر `clean_launch` في قسم `[mods]` من `lmb.toml`. الموافقة بتسمح بتشغيل **كل المودات المفعّلة**. لو رافض، اختار N والمثبّت هيقف قبل نسخ ملفات المود.

الإقلاع المباشر تجريبي ومخصص لـLarpMoreBetter 0.9.1 مع بنية Xbox Series 1.0.2.1. المثبّت بيتعرف على ترتيب الملفات، والـDLL بيفحص توافق النسخة وقت التشغيل. لو ظهر `rejecting LARP direct boot` في السجل، ابعت رقم إصدار البورت ورسالة الرفض مع البلاغ.

لو التثبيت نجح هتشوف `Installed and verified` أو `Already up to date`. شغّل البورت زي العادة. عشان تتأكد إن اللعبة استخدمت التعريب، راجع أحدث تشغيل في `mods/gta6_arabic_fr.log` ودور على `Arabic active` بعد ظهور النصوص.

## التحديث التلقائي

افتح نفس ملف الـBAT تاني واختار البورت. المثبّت بيسأل GitHub عن أحدث إصدار وقت الفتح بس. لو فيه إصدار أحدث متوافق بينزّل الـZIP الكامل مرة واحدة، وبيطابق حجم الملف وبصمة SHA-256 المنشورة وبصمات ملفات المود. بيستخدم النسخة المتحقّق منها تاني من `%LOCALAPPDATA%/ERROR404/GTA6-Egyptian-Arabic/Updates`، وبينسخ الملفات المختلفة بس. مش بيشغّل سكربت تثبيت جديد من التحميل. لو إصدار مستقبلي غيّر شكل الحزمة، استخدم المثبّت اللي نازل معاه.

عشان تستخدم فحص البورتات، شغّل المثبّت اللي مع Preview 33. التحديث التلقائي بينقل ملفات المود بس، فنسخة المثبّت القديم بتفضل زي ما هي. لو GitHub مش متاح، التثبيت يقدر يستخدم الملفات المحلية. لو التحقق فشل، العملية بتقف قبل تغيير ملفات البورت. المثبّت بيرفض الرجوع لإصدار أقدم لو فيه سجل تثبيت أحدث.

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

[نتائج الفحص](QA_v2.4.0_preview_33.md) · [الإبلاغ عن مشكلة](https://github.com/ERROR404-OG/GTA6-Egyptian-Arabic/issues/new/choose). في البلاغ اكتب البورت وإصداره ورسالة الخطأ، ومن غير بيانات شخصية.
