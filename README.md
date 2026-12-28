<div align="center">

![غلاف مشروع FileVault - AnTool Suite](assets/images/hero-banner.jpg)

# FileVault (AnTool Suite v2.1.0)

**مدير ملفات ويب متكامل ومتقدّم لهواتف أندرويد (مع دعم Root وTermux)**  
تصفّح الملفات، إدارة تطبيقات APK، التعامل مع صور الأنظمة (EXT4 / F2FS / exFAT / FAT32)، ورفع/تحميل الملفات عبر المتصفح بحماية رمز PIN.

![التقنية](https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white)
![الواجهة](https://img.shields.io/badge/HTML%20%7C%20CSS%20%7C%20JS-Vanilla-D4C12F?style=for-the-badge&logo=javascript&logoColor=black)
![المنصة](https://img.shields.io/badge/Android-Termux%20%2B%20Root-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![الخصوصية](https://img.shields.io/badge/GIFs-No%20Local%20GIFs-18181C?style=for-the-badge)

</div>

---

## 1. نبذة عن التطبيق ومميزاته

**FileVault** (المبني ضمن **AnTool Suite v2.1.0**) هو تطبيق ويب محلي خفيف وسريع يعمل كخادم Python واحد (`antool.py`) داخل **Termux** على هواتف أندرويد، ويوفر واجهة متصفح داكنة وعصرية بلمسات ذهبية للتحكم الكامل بالملفات والنظام والتطبيقات عبر الشبكة المحلية أو داخل الهاتف نفسه.

![أبرز وحدات ومميزات FileVault](assets/images/features-overview.jpg)

### أبرز المميزات مرتّبة

1. **إدارة ملفات متكاملة بتبويبات متعدّدة:** تصفّح المسارات الداخلية، بطاقة microSD، ومسارات النظام (مع صلاحيات Root عند توفرها) مع تبويبات، نسخ، نقل، قص، إعادة تسمية جماعية (Batch Rename)، وحذف آمن.
2. **حماية برمز PIN وجلسات مؤقتة:** لا يمكن لأي جهاز فتح الواجهة دون إدخال رمز الـ PIN الذي يُطبع في طرفية Termux عند التشغيل، مع إدارة جلسات بمدة صلاحية افتراضية (`12` ساعة).
3. **إدارة الأرشيفات وصور الأقراص (Disk Images):** فتح وتعديل وفك ضغط ملفات `ZIP / TAR / 7Z` وصور الأنظمة (`androidfs.bin` و`img`)، مع أداة تهيئة (Format) لأنظمة `EXT4 / EXT2 / EXT3 / F2FS / exFAT / FAT32`.
4. **مدير تطبيقات APK مدمج:** فحص ملفات APK المثبتة والمحفوظة، استخراجها، عرض الأيقونات الحقيقية، وتثبيتها مباشرة (مع دعم التثبيت الصامت عند توفر Root).
5. **قاعدة بيانات SQLite محلية (`db.py`):** حفظ التفضيلات، الإشارات المرجعية، سجل النشاط، التاريخ، وتخصيص الأيقونات محلياً داخل `antool.db`.
6. **مكتبة أيقونات SVG غير متصلة بالإنترنت (`icons.py`):** أيقونات واضحة وسريعة تعمل بالكامل دون الحاجة للاتصال بالإنترنت.
7. **كشف ذكي لبطاقات microSD (`sdcard.py`):** نظام فحص رباعي الخطط (Plans A, B, C, D) لاكتشاف وحدات التخزين الخارجية بدقة حتى مع اختلاف تسميات المسارات في أندرويد.
8. **تخصيص الواجهة والأداء:** وضع داكن/فاتح، شاشة إعدادات مفصّلة لإخفاء أو إظهار أزرار الشريط العلوي، ووضع منخفض استهلاك المعالج (Low CPU mode).

---

## 2. أشياء عملية يمكن فعلها داخل التطبيق

| المهمة العملية | كيف تنفّذها داخل FileVault | الفائدة المباشرة |
| :--- | :--- | :--- |
| **نقل الملفات بين الهاتف والحاسوب** | افتح رابط السيرفر من متصفح الحاسوب على نفس شبكة Wi-Fi واستخدم Upload / Download | وداعاً لكابلات USB وبطء النقل التقليدي |
| **إدارة وتعديل ملفات النظام والـ Root** | تصفّح مسارات مثل `/data` و`/system` مع تعديل الصلاحيات (`chmod / chown`) | تحكم كامل ودقيق من شاشة واسعة |
| **تثبيت أو فحص ملفات APK** | افتح تبويب `APKs` واضغط `Install` أو `Open as tab (Inspect ZIP)` | فحص محتوى التطبيق قبل تثبيته أو أخذ نسخة احتياطية |
| **تصفّح وتهيئة صور الأقراص (`img`)** | افتح صورة النظام كأرشيف أو استخدم نافذة `Format Image` | تجهيز صور EXT4 / F2FS / exFAT / FAT32 بضغطة زر |
| **العمل على أكثر من مجلد معاً** | استخدم شريط التبويبات العلوي مع البحث الفوري والقائمة الجانبية | مقارنة المسارات ونقل الملفات بسرعة |
| **تخصيص الأداء والمظهر** | من شاشة `Settings` فعّل `Low CPU mode` أو عدّل حجم القوائم والأزرار | تجربة مريحة حتى على الهواتف المتوسطة |

### لقطات ثابتة من واجهة التطبيق

> تم اختيار صور ثابتة فقط (بدون ملفات GIF محلية)، كما تم **تمويه (Blur)** الخلفيات وأسماء التطبيقات في اللقطات الحساسة حفاظاً على الخصوصية.

| شاشة القفل (PIN) | متصفّح الملفات (`/data`) | قائمة الخيارات (خلفية مموّهة) |
| :---: | :---: | :---: |
| ![شاشة تسجيل الدخول برمز PIN](assets/images/screen-login.jpg) | ![متصفح الملفات الداخلي](assets/images/screen-file-browser.jpg) | ![قائمة الخيارات السريعة مع تمويه الخلفية](assets/images/screen-menu-options.jpg) |

| مدير تطبيقات APK (أسماء مموّهة) | نافذة تهيئة صور الأقراص | شاشة الإعدادات والتخصيص |
| :---: | :---: | :---: |
| ![مدير تطبيقات APK بأسماء مموّهة](assets/images/screen-apk-manager.jpg) | ![نافذة تهيئة صور الأقراص EXT4 و F2FS](assets/images/screen-format-image.jpg) | ![شاشة الإعدادات والتخصيص](assets/images/screen-settings.jpg) |

---

## 3. شرح مبسط لمفهوم الـ Port (المنفذ) مع أمثلة عملية

![رسم توضيحي لمفهوم المنفذ Port](assets/images/port-diagram.jpg)

تخيّل أن عنوان الـ IP (مثل `127.0.0.1` أو `192.168.1.15`) هو **عنوان المبنى** الذي يعيش فيه هاتفك على الشبكة، بينما الـ **Port (المنفذ)** هو **رقم الشقة أو الباب** الذي يستقبل منه البرنامج الطلبات.

- يمكن لجهاز واحد تشغيل عدة برامج في نفس الوقت (موقع ويب، قاعدة بيانات، وتطبيق FileVault)، ويمنع الـ **Port** تداخل البيانات بينها لأن كل برنامج يقف خلف رقم باب مختلف.
- في مشروع **AnTool / FileVault**، إذا لم تحدد منفذاً يدوياً عبر الخيار `--port`، يختار البرنامج تلقائياً منفذاً عشوائياً آمناً بين **`10000` و`65000`**.

### أمثلة عملية على أشهر المنافذ (Ports)

| رقم المنفذ | الاستخدام الشائع | مثال على الرابط |
| :--- | :--- | :--- |
| **`80` / `443`** | مواقع الإنترنت العادية (HTTP / HTTPS) | `https://example.com` |
| **`3000`** | تطبيقات Node.js / React المحلية | `http://localhost:3000` |
| **`5500`** | إضافة Live Server في VS Code | `http://127.0.0.1:5500` |
| **`8080`** | خوادم محلية وبديلة سهلة التذكّر | `http://127.0.0.1:8080` |
| **`10000–65000`** | **المنفذ الافتراضي العشوائي في FileVault** | `http://192.168.1.15:48210` |

> للتعمّق أكثر في حل مشكلة المنفذ المشغول (`Address already in use`) والفرق بين `--local` والشبكة المحلية، راجع [دليل المنافذ التفصيلي](docs/PORT-GUIDE.md).

---

## 4. خريطة شجرة الملفات

### أ) هيكل حزمة التوثيق الحالية (داخل الـ ZIP)

```text
AnPhone-FileVault-Docs/
├── README.md                          # ملف التوثيق الرئيسي باللغة العربية
├── assets/
│   └── images/                        # صور ثابتة فقط (لا توجد ملفات GIF محلية)
│       ├── hero-banner.jpg            # صورة الغلاف (Nano Banana)
│       ├── features-overview.jpg      # صورة الوحدات والمميزات (Nano Banana)
│       ├── port-diagram.jpg           # رسم توضيحي لمفهوم المنفذ Port (Nano Banana)
│       ├── screen-login.jpg           # لقطة شاشة القفل برمز PIN
│       ├── screen-file-browser.jpg    # لقطة متصفح ملفات النظام
│       ├── screen-menu-options.jpg    # لقطة قائمة الخيارات (خلفية مموّهة)
│       ├── screen-format-image.jpg    # لقطة نافذة تهيئة صور الأقراص
│       ├── screen-apk-manager.jpg     # لقطة مدير APK (أسماء مموّهة)
│       └── screen-settings.jpg        # لقطة شاشة الإعدادات
├── docs/
│   ├── PORT-GUIDE.md                  # شرح موسّع للمنافذ وحل المشاكل الشائعة
│   └── PRIVACY-CHECKLIST.md           # قائمة تحقق الخصوصية وتمويه الصور
└── src/
    ├── demo-port.html                 # صفحة HTML تفاعلية لتجربة اختيار المنفذ
    └── sample-config.json             # نموذج إعدادات عام خالٍ من البيانات الشخصية
```

### ب) هيكل المشروع الفعلي (`AnPhone.zip`)

```text
AnPhone/
├── antool.py          # الخادم الرئيسي (HTTP Server + API + إدارة الملفات والنظام)
├── db.py              # طبقة التخزين المحلية بقاعدة بيانات SQLite
├── icons.py           # مكتبة أيقونات SVG المدمجة (تعمل بدون إنترنت)
├── sdcard.py          # كاشف بطاقة microSD بـ 4 خطط (A / B / C / D)
├── antool.db          # قاعدة البيانات المحلية للإعدادات والسجل والمفضلة
└── static/
    ├── index.html     # هيكل واجهة الويب الرئيسية (FileVault)
    ├── style.css      # التنسيقات والألوان والوضع الداكن/الذهبي
    ├── app.js         # منطق الواجهة والتصفح وإدارة التبويبات والحالة
    ├── addons.js      # الإضافات واللوحات المتقدمة
    └── icons/         # 29 أيقونة SVG قياسية
```

---

## 5. طريقة الوصول والتشغيل خطوة بخطوة

### المتطلبات الأساسية
- هاتف أندرويد مثبت عليه تطبيق **Termux** (يفضّل توفر صلاحيات Root للوصول إلى مسارات النظام والتثبيت الصامت لملفات APK).
- توفر **Python 3** (يمكن تثبيته داخل Termux عبر `pkg install python`).

### خطوات التشغيل

1. **فك ضغط المشروع والدخول إلى مجلده:**
   ```bash
   unzip AnPhone.zip -d AnPhone
   cd AnPhone
   ```

2. **تشغيل الخادم بالمنفذ العشوائي الافتراضي:**
   ```bash
   python antool.py
   ```
   سيطلب منك البرنامج إدخال رقم المنفذ (اضغط Enter لاختيار منفذ عشوائي بين `10000` و`65000`)، ثم إدخال رمز **PIN** أو تركه فارغاً لتوليد رمز من 6 أرقام تلقائياً.

3. **التشغيل المباشر على منفذ محدد (مثال `8080`):**
   ```bash
   python antool.py --port 8080
   ```

4. **التقييد بالجهاز نفسه فقط (أكثر أماناً خارج المنزل):**
   ```bash
   python antool.py --port 8080 --local
   ```

5. **خيارات إضافية مفيدة للمطورين:**
   - `--dev static/index.html` : تقديم ملف HTML مباشرة من القرص أثناء التعديل.
   - `--embed static/index.html` : دمج واجهة الويب داخل `antool.py`.
   - `--selftest` : تشغيل الاختبارات المدمجة دون الحاجة لصلاحيات Root.
   - `--debug` : طباعة تفاصيل الأخطاء في الطرفية.

6. **الدخول من المتصفح:**
   افتح الرابط المطبوع في الطرفية (مثل `http://127.0.0.1:8080` على نفس الهاتف أو `http://192.168.x.x:8080` من حاسوب على نفس الشبكة)، ثم أدخل رمز **PIN**.

---

## 6. أهم الأكواد المستخدمة (HTML / JS)

### أ) هيكل شريط الرأس والتحديد المتعدد (`static/index.html`)

```html
<div class="header">
  <button class="ibtn" id="hb-menu" data-a="menu" title="Menu">
    <i class="fa-solid fa-bars" style="font-size:1.1rem"></i>
  </button>
  <div class="folder-name" id="hn">FileVault</div>
  <button class="ibtn" id="hb-hist" data-a="hist" title="History">
    <i class="fa-solid fa-clock-rotate-left"></i>
  </button>
  <button class="ibtn" id="hb-sort" data-a="smenu" title="View & Sort">
    <i class="fa-solid fa-sliders"></i>
  </button>
  <button class="ibtn" id="hb-search" data-a="sopen" title="Search">
    <i class="fa-solid fa-magnifying-glass"></i>
  </button>
  <button class="ibtn" id="thb" data-a="thm" title="Switch theme">
    <i class="fa-solid fa-moon"></i>
  </button>
  <button class="ibtn" id="hb-more" data-a="mmenu" title="More options">
    <i class="fa-solid fa-ellipsis-vertical"></i>
  </button>
</div>
<div class="bc" id="bc"></div>
<div id="fc"><div id="fg" class="fgrid"></div></div>
```

### ب) تصنيف امتدادات الملفات وإدارة المسارات (`static/app.js`)

```javascript
const $ = s => document.querySelector(s);
const $$ = s => [...document.querySelectorAll(s)];

const EXT = {
  image: 'jpg jpeg png gif webp bmp svg ico heic avif',
  video: 'mp4 mkv webm mov avi 3gp m4v',
  audio: 'mp3 wav ogg m4a aac flac opus amr',
  doc: 'txt md prop log ini cfg conf csv tsv rtf',
  code: 'js ts json xml html htm css sh py rc java kt c cpp h sql',
  archive: 'zip rar 7z tar gz tgz bz2 xz img',
  pdf: 'pdf',
  sheet: 'xlsx xls ods',
  apk: 'apk apks apkm xapk xpk apkx'
};

const X = {};
Object.keys(EXT).forEach(k => EXT[k].split(' ').forEach(e => X[e] = k));
const typeOf = n => X[(n.includes('.') ? n.split('.').pop() : '').toLowerCase()] || 'file';

// تنظيف المسارات والتعامل مع مسارات الأرشيفات المدمجة (arch:)
const isArchP = p => typeof p == 'string' && p.startsWith('arch:');
const cleanP = p => {
  if (isArchP(p)) {
    const r = p.slice(5), i = r.indexOf('::');
    const arch = i < 0 ? r : r.slice(0, i);
    const sub = i < 0 ? '' : r.slice(i + 2).replace(/^\/+|\/+$/g, '');
    return 'arch:' + cleanP(arch) + '::' + sub;
  }
  p = ('/' + String(p || '/')).replace(/\/+/g, '/');
  return p.length > 1 ? p.replace(/\/+$/, '') : p;
};
```

### ج) مثال تشغيل الصفحة التفاعلية لتجربة المنافذ (`src/demo-port.html`)

بإمكانك فتح الملف المرفق [`src/demo-port.html`](src/demo-port.html) مباشرة في أي متصفح لتجربة تغيير رقم المنفذ ووضع الاتصال (`--local` مقابل LAN) والحصول على أمر التشغيل الجاهز.

---

## 7. إضافة حركة عبر روابط GIF خارجية (اختياري)

التزاماً بعدم تضمين أي ملفات `.gif` داخل الأرشيف، لا يحتوي هذا الملف المضغوط على أي GIF محلي. إذا رغبت مستقبلاً بإضافة حركة بصرية في GitHub أو منصات العرض، يمكنك استخدام **رابط إنترنت خارجي مباشر** بهذا الشكل:

```markdown
![معاينة متحركة للتطبيق](https://example.com/your-hosted-demo.gif)
```

---

## 8. أسئلة شائعة (FAQ) وملاحظات الأمان

- **هل يعمل التطبيق بدون روت (Root)؟**  
  نعم، يمكنك تصفّح مساحة التخزين الداخلية والمجلدات المسموح بها في Termux، لكن ميزات مثل تعديل مسارات النظام (`/data`, `/system`) والتثبيت الصامت لملفات APK تتطلب Root.
- **هل يمكن استخدامه على الشبكة العامة؟**  
  لا يُنصح بفتح المنفذ مباشرة على الإنترنت العام. استخدمه محلياً (`--local`) أو على شبكة Wi-Fi موثوقة، واحرص على تعيين رمز PIN قوي.
- **كيف أتحقق من خصوصية الصور قبل النشر؟**  
  راجع [قائمة تحقق الخصوصية](docs/PRIVACY-CHECKLIST.md) المرفقة في مجلد `docs/`.
- **ماذا عن رابط GitHub أو الرخصة (License)؟**  
  يمكنك إضافة رابط المستودع الخاص بك ورخصة مفتوحة المصدر (مثل MIT) فور رفع المشروع إلى GitHub.

---

<div align="center">

**تم إعداد حزمة التوثيق هذه خصيصاً لمشروع FileVault (AnTool Suite) — جميع الصور مخزّنة كملفات ثابتة داخل `assets/images/`.**

</div>
