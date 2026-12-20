# GTA VI — Egyptian Arabic Localization 🇪🇬
# تعريب GTA VI باللهجة المصرية العامية — By ERROR404

تعريب كامل ومتكامل للعبة **Grand Theft Auto VI** باللهجة المصرية العامية الطبيعية (بدون تنقيح أو قيود) بواسطة **ERROR404**، مصمم كـ **مود مباشر** (`mods\`) يشتغل على أي بورت بيدعم المودات الأصلية بدون أي تعديل على ملفات اللعبة أو البورت!

A complete, natural **Egyptian Arabic** localization mod for **Grand Theft Auto VI** by **ERROR404**, packaged as a clean drop-in `mods\` addon compatible with any GTA VI port that supports native DLL mods.

---

## المميزات — Features

- **568,620 سطر معرّب بالكامل** باللهجة المصرية العامية (قوائم + موبايل + سوشيال ميديا + رسايل + حوارات + مهام).
- **وضعين للتشغيل:**
  - **التعريب الكامل** (`subtitles_only = false`): الواجهة + الموبايل + السوشيال + الحوارات.
  - **ترجمة الحوارات فقط** (`subtitles_only = true`): واجهة إنجليزية أصلية + سابتايتل مصري.
- **خط `Cairo Comfort` مخصص ومطوّر للعبة (4 أوزان حقيقية):**
  - Regular (`450`) / Bold (`650`) / Heavy (`780`) / True Italic (`620`) مع الحفاظ 100% على حروف وأرقام روكستار الإنجليزية الأصلية.
  - تسطيح كامل للـ contours المتداخلة (`removeOverlaps`) عشان حرف الألف والهمزات والـ `لا` يبانوا نضاف وخفاف زي الخط الأصلي.
  - مرفق أيضاً خط **`Tajawal Comfort`** كخيار بديل جاهز.
- **بدون بقع تشكيل أو تاجات مكسورة:** إزالة علامات التشكيل المتصادمة في Scaleform (`26,336` سطر) + تصليح كل ألوان الـ HUD المتداخلة (`0` أخطاء `QTAG` / UTF-8 / `~` / `COLOR_`).
- **حماية الـ `@mentions` والـ `#hashtags` والروابط** داخل الـ RTL (`@tittymeat` و `#shortkings` بتظهر بترتيبها الإنجليزي الصحيح).
- **توازن ذكي للسطور (Anti-Orphan DP Wrapping):** إعادة لف ذكية لـ `277,609` سطر في الحوارات ورسائل الموبايل (`PHONE_SMS`) والسوشيال (`SOCIAL`) لمنع السطور اليتيمة بكلمة واحدة.
- **أسماء الموديلات والشركات والأسلحة بالإنجليزي الأصلي:** **180** هاش لموديلات وشركات وأسلحة (`Carbonizzare`, `Enduro 72`, `FCR 1000`, `XLS`, `Benefactor`, `Schyster`, ...) بتفضل إنجليزي من روكستار بينما الأنواع العامة بتظهر عربي (`عربية SUV`, `دراجة ATV`, `عجلة BMX`, `شمال`).
- **مراجعة وتصحيح المذكر والمؤنث:** مراجعة `653` سطر متناقض وتصحيح `140` سطر منهم فعلياً في السياق.

---

## البورتات المدعومة — Supported Ports

المود شغال كـ drop-in داخل مجلد `mods\` على أي بورت بيدعم Native Mods:
- **VODKA** (NVIDIA / RDNA)
- **LARP** (AMD)
- **LARPCity**
- وأي بورت تاني لـ **GTA VI** بيدعم تحميل ملفات `.dll` من مجلد `mods\`.

---

## التثبيت — Installation

### الطريقة السهلة (ضغطة واحدة — Recommended)
1. حمّل أحدث ملف من صفحة **Releases** (`GTA6-Egyptian-Arabic-v1.0.zip`) وفك الضغط.
2. شغّل **`Install_Egyptian_Arabic.bat`**.
3. البرنامج هيكتشف مكان البورت تلقائي (أو اسحب مجلد البورت جوّه النافذة)، واختار:
   - الوضع: **1) تعريب كامل** أو **2) حوارات فقط**
   - الخط: **1) Cairo Comfort (موصى به)** أو **2) Tajawal Comfort**
4. افتح البورت واتأكد إن `gta6_arabic_fr.dll` متفعّل في قائمة المودات.

### الطريقة اليدوية — Manual Drop-in
انسخ مجلد **`mods\`** مباشرة جوه مجلد البورت (جنب `vodka.exe` أو ملف تشغيل البورت) ووافق على الاستبدال.

---

## التعديل السريع — Quick Config

افتح الملف `mods\gta6_arabic_fr.ini`:
```ini
[arabic]
enabled = true
target_language = all
subtitles_only = false   ; true = English UI + Egyptian Arabic subtitles only
font = cairo_comfort     ; cairo_comfort | tajawal_comfort
```

---

## الحقوق والشكر — Credits

- **ملف التحميل (`gta6_arabic_fr.dll`) ومعمارية `LAR1` / `LAF1`:** كل الشكر للمطوّر [**Tetn_5**](https://github.com/Tetn5/GTA6-Arabic) على مشروعه الأساسي الرائع لتعريب GTA VI.
- **النسخة المصرية المحسّنة، الخطوط المخصصة (`Cairo Comfort` / `Tajawal Comfort`)، السكربتات، وتنسيق السطور وحماية التاجات والمنشنز:** **By ERROR404** (إصدار `v1.0.0`).

---

> **ملاحظة:** المشروع ده يحتوي على ملفات ترجمة وخطوط فقط ومش بيحتوي على أي ملفات أصلية من اللعبة.
