<div align="center">

![غلاف مشروع FileVault - AnTool Suite](assets/images/hero-banner.jpg)

# FileVault (AnTool Suite v2.1.0) — 7rubWEB

**مدير ملفات ويب متكامل ومتقدّم لهواتف أندرويد (مع دعم Root وTermux)**  
تصفّح الملفات، إدارة تطبيقات APK، التعامل مع صور الأنظمة (EXT4 / F2FS / exFAT / FAT32)، ورفع/تحميل الملفات عبر المتصفح بحماية رمز PIN.

![التقنية](https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white)
![الواجهة](https://img.shields.io/badge/HTML%20%7C%20CSS%20%7C%20JS-Vanilla-D4C12F?style=for-the-badge&logo=javascript&logoColor=black)
![المنصة](https://img.shields.io/badge/Android-Termux%20%2B%20Root-3DDC84?style=for-the-badge&logo=android&logoColor=white)
![الخصوصية](https://img.shields.io/badge/GIFs-External%20URLs%20Only-18181C?style=for-the-badge)

</div>

---

## 1. نبذة عن التطبيق ومميزاته

**FileVault** (ضمن مشروع **7rubWEB / AnTool Suite v2.1.0**) هو تطبيق ويب محلي خفيف وسريع يعمل كخادم Python واحد (`antool.py`) داخل **Termux** على هواتف أندرويد، ويوفر واجهة متصفح داكنة وعصرية بلمسات ذهبية للتحكم الكامل بالملفات والنظام والتطبيقات عبر الشبكة المحلية أو داخل الهاتف نفسه.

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

## 2. دليل التنزيل والاستخراج والتشغيل خطوة بخطوة (بالصور)

> تم **تمويه (Blur)** شريط المسارات في جميع صور مدير الملفات (`ZArchiver`) أدناه لحماية الخصوصية.

### الطريقة السريعة: التنزيل المباشر والتشغيل من Termux (موصى بها)

بدلاً من التنزيل والاستخراج اليدوي، يمكنك تثبيت المشروع وتشغيله مباشرةً من **Termux** باستخدام رابط المستودع الرسمي [`https://github.com/ibr7780a/7rubWEB`](https://github.com/ibr7780a/7rubWEB):

```bash
# 1) منح صلاحية التخزين وتحديث الحزم وتثبيت Python و Git
termux-setup-storage
pkg update && pkg upgrade -y
pkg install python git -y

# 2) استنساخ المستودع مباشرة والدخول إليه
git clone https://github.com/ibr7780a/7rubWEB.git
cd 7rubWEB

# 3) تشغيل الخادم
python antool.py
```

**أو في أمر واحد عبر تحميل ملف ZIP مباشرة (`curl` + `unzip`):**

```bash
pkg install python curl unzip -y && curl -L -o 7rubWEB.zip https://github.com/ibr7780a/7rubWEB/archive/refs/heads/main.zip && unzip -q 7rubWEB.zip && cd 7rubWEB-main && python antool.py
```

---

### الطريقة اليدوية: الخطوة 1: تنزيل المشروع من GitHub بصيغة ZIP
افتح مستودع المشروع على GitHub: [`github.com/ibr7780a/7rubWEB`](https://github.com/ibr7780a/7rubWEB)، اضغط على زر **Code** الأخضر، ثم اختر **Download ZIP** وانتظر حتى يكتمل تنزيل ملف `7rubWEB-main.zip`.

| الضغط على Download ZIP من GitHub | جاري تنزيل `7rubWEB-main.zip` |
| :---: | :---: |
| ![تنزيل المشروع بصيغة ZIP من GitHub](assets/images/step-1-download-github.jpg) | ![شاشة التنزيلات أثناء تحميل الملف](assets/images/step-2-downloading-zip.jpg) |

---

### الخطوة 2: استخراج الملف المضغوط عبر ZArchiver
افتح تطبيق **ZArchiver** وانتقل إلى مجلد التنزيلات، ثم اضغط على ملف `7rubWEB-main.zip` واختر **`Extract to ./<Archive name>/`** (أو **`Extract here`**) لفك الضغط وإظهار مجلد `7rubWEB-main`.

| قائمة فك الضغط في ZArchiver (مسار مموّه) | المجلد بعد الاستخراج (مسار مموّه) |
| :---: | :---: |
| ![خيار الاستخراج في ZArchiver](assets/images/step-3-extract-menu.jpg) | ![مجلد 7rubWEB-main بعد الاستخراج](assets/images/step-4-extracted-folder.jpg) |

---

### الخطوة 3: نقل المجلد إلى مجلد `Android`
اضغط مطوّلاً على مجلد **`7rubWEB-main`** واختر **Cut (قص)** أو **Copy (نسخ)**، ثم انتقل إلى مجلد **`Android`** في الذاكرة الداخلية والصق المجلد داخله بجانب `data` و`media` و`obb`.

| اختيار وجهة النقل (مسار مموّه) | داخل مجلد `Android` (مسار مموّه) | بعد لصق `7rubWEB-main` (مسار مموّه) |
| :---: | :---: | :---: |
| ![اختيار مجلد الوجهة](assets/images/step-5-move-destination.jpg) | ![داخل مجلد Android](assets/images/step-6-android-folder.jpg) | ![مجلد 7rubWEB-main داخل Android](assets/images/step-7-pasted-in-android.jpg) |

---

### الخطوة 4: فتح Termux وإعداد البيئة والتحقق من الـ Root
افتح تطبيق **Termux** حتى تظهر لك شاشة الترحيب ومؤشر الأوامر `~ $`:

![واجهة الترحيب في تطبيق Termux](assets/images/step-8-open-termux.jpg)

ثم نفّذ الأوامر التالية بالترتيب:

1. **منح Termux صلاحية الوصول للتخزين الداخلي (ضروري جداً):**
   ```bash
   termux-setup-storage
   ```
   *(اضغط **Allow / سماح** عند ظهور نافذة إذن التخزين في أندرويد).*

2. **تحديث الحزم وتثبيت Python:**
   ```bash
   pkg update && pkg upgrade -y
   pkg install python -y
   ```

3. **التأكد من وجود صلاحيات الروت (Root):**
   ```bash
   su
   id
   ```
   - إذا طُلب منك منح صلاحية Root عبر Magisk / KernelSU / APatch اضغط **Grant / سماح**.
   - إذا ظهر في المخرجات `uid=0(root)` فهذا يؤكد أن الروت يعمل بنجاح.

   **تأكيد منح صلاحية الروت لتطبيق Termux (`Grant Superuser`):**

   ![منح صلاحية Superuser لتطبيق Termux](assets/images/step-9-grant-superuser.jpg)

4. **الانتقال إلى مجلد المشروع داخل `Android` وتشغيل السكربت:**
   ```bash
   cd /sdcard/Android/7rubWEB-main
   ls
   python antool.py
   ```
   *(في حال كانت الملفات داخل مجلد فرعي إضافي مثل `7rubWEB-main/7rubWEB-main`، انتقل إليه بالأمر `cd 7rubWEB-main`).*

5. **التشغيل على منفذ محدد أو للجهاز فقط:**
   ```bash
   # تشغيل على المنفذ 8080 (متاح على شبكة Wi-Fi المنزلية)
   python antool.py --port 8080

   # تشغيل على المنفذ 8080 للجهاز نفسه فقط (أكثر أماناً)
   python antool.py --port 8080 --local
   ```

6. **الدخول من المتصفح:**
   سيطلب منك السكربت إدخال رقم المنفذ (اضغط Enter لعشوائي) ورمز **PIN** (أو تركه فارغاً لتوليد رمز تلقائي)، ثم افتح الرابط الظاهر في الطرفية داخل المتصفح وأدخل الـ PIN.

> **ملاحظة:** للخروج من وضع الروت (`#`) اكتب `exit`، ولإيقاف الخادم في أي وقت اضغط **`Ctrl + C`**.

---

## 3. أشياء عملية يمكن فعلها داخل التطبيق

| المهمة العملية | كيف تنفّذها داخل FileVault | الفائدة المباشرة |
| :--- | :--- | :--- |
| **نقل الملفات بين الهاتف والحاسوب** | افتح رابط السيرفر من متصفح الحاسوب على نفس شبكة Wi-Fi واستخدم Upload / Download | وداعاً لكابلات USB وبطء النقل التقليدي |
| **إدارة وتعديل ملفات النظام والـ Root** | تصفّح مسارات مثل `/data` و`/system` مع تعديل الصلاحيات (`chmod / chown`) | تحكم كامل ودقيق من شاشة واسعة |
| **تثبيت أو فحص ملفات APK** | افتح تبويب `APKs` واضغط `Install` أو `Open as tab (Inspect ZIP)` | فحص محتوى التطبيق قبل تثبيته أو أخذ نسخة احتياطية |
| **تصفّح وتهيئة صور الأقراص (`img`)** | افتح صورة النظام كأرشيف أو استخدم نافذة `Format Image` | تجهيز صور EXT4 / F2FS / exFAT / FAT32 بضغطة زر |
| **العمل على أكثر من مجلد معاً** | استخدم شريط التبويبات العلوي مع البحث الفوري والقائمة الجانبية | مقارنة المسارات ونقل الملفات بسرعة |
| **تخصيص الأداء والمظهر** | من شاشة `Settings` فعّل `Low CPU mode` أو عدّل حجم القوائم والأزرار | تجربة مريحة حتى على الهواتف المتوسطة |

### لقطات ثابتة من واجهة التطبيق

| شاشة القفل (PIN) | متصفّح الملفات (`/data`) | قائمة الخيارات (خلفية مموّهة) |
| :---: | :---: | :---: |
| ![شاشة تسجيل الدخول برمز PIN](assets/images/screen-login.jpg) | ![متصفح الملفات الداخلي](assets/images/screen-file-browser.jpg) | ![قائمة الخيارات السريعة مع تمويه الخلفية](assets/images/screen-menu-options.jpg) |

| مدير تطبيقات APK (أسماء مموّهة) | نافذة تهيئة صور الأقراص | شاشة الإعدادات والتخصيص |
| :---: | :---: | :---: |
| ![مدير تطبيقات APK بأسماء مموّهة](assets/images/screen-apk-manager.jpg) | ![نافذة تهيئة صور الأقراص EXT4 و F2FS](assets/images/screen-format-image.jpg) | ![شاشة الإعدادات والتخصيص](assets/images/screen-settings.jpg) |

---

## 4. شرح مبسط لمفهوم الـ Port (المنفذ) مع أمثلة عملية

![رسم توضيحي لمفهوم المنفذ Port](assets/images/port-diagram.jpg)

تخيّل أن عنوان الـ IP (مثل `127.0.0.1` أو `192.168.1.15`) هو **عنوان المبنى** الذي يعيش فيه هاتفك على الشبكة، بينما الـ **Port (المنفذ)** هو **رقم الشقة أو الباب** الذي يستقبل منه البرنامج الطلبات.

- يمكن لجهاز واحد تشغيل عدة برامج في نفس الوقت (موقع ويب، قاعدة بيانات، وتطبيق FileVault)، ويمنع الـ **Port** تداخل البيانات بينها لأن كل برنامج يقف خلف رقم باب مختلف.
- في مشروع **AnTool / FileVault**، إذا لم تحدد منفذاً يدوياً عبر الخيار `--port`، يختار البرنامج تلقائياً منفذاً عشوائياً آمناً بين **`10000` و`65000`**.

| رقم المنفذ | الاستخدام الشائع | مثال على الرابط |
| :--- | :--- | :--- |
| **`80` / `443`** | مواقع الإنترنت العادية (HTTP / HTTPS) | `https://example.com` |
| **`3000`** | تطبيقات Node.js / React المحلية | `http://localhost:3000` |
| **`5500`** | إضافة Live Server في VS Code | `http://127.0.0.1:5500` |
| **`8080`** | خوادم محلية وبديلة سهلة التذكّر | `http://127.0.0.1:8080` |
| **`10000–65000`** | **المنفذ الافتراضي العشوائي في FileVault** | `http://192.168.1.15:48210` |

> للتعمّق أكثر في حل مشكلة المنفذ المشغول (`Address already in use`) والفرق بين `--local` والشبكة المحلية، راجع [دليل المنافذ التفصيلي](docs/PORT-GUIDE.md).

---

## 5. خريطة شجرة الملفات

```text
AnPhone-FileVault-Docs/
├── README.md                              # ملف التوثيق الرئيسي باللغة العربية
├── assets/
│   └── images/                            # صور ثابتة فقط (لا توجد ملفات GIF محلية)
│       ├── hero-banner.jpg                # صورة الغلاف (Nano Banana)
│       ├── features-overview.jpg          # صورة الوحدات والمميزات (Nano Banana)
│       ├── port-diagram.jpg               # رسم توضيحي لمفهوم المنفذ Port (Nano Banana)
│       ├── step-1-download-github.jpg     # التنزيل من GitHub
│       ├── step-2-downloading-zip.jpg     # جاري تنزيل ZIP
│       ├── step-3-extract-menu.jpg        # قائمة الاستخراج في ZArchiver (مسار مموّه)
│       ├── step-4-extracted-folder.jpg    # المجلد بعد الاستخراج (مسار مموّه)
│       ├── step-5-move-destination.jpg    # اختيار وجهة النقل (مسار مموّه)
│       ├── step-6-android-folder.jpg      # مجلد Android (مسار مموّه)
│       ├── step-7-pasted-in-android.jpg   # بعد لصق المشروع في Android (مسار مموّه)
│       ├── step-8-open-termux.jpg         # واجهة فتح Termux
│       ├── step-9-grant-superuser.jpg     # تأكيد منح صلاحية الروت لـ Termux
│       ├── screen-login.jpg               # لقطة شاشة القفل برمز PIN
│       ├── screen-file-browser.jpg        # لقطة متصفح ملفات النظام
│       ├── screen-menu-options.jpg        # لقطة قائمة الخيارات (خلفية مموّهة)
│       ├── screen-format-image.jpg        # لقطة نافذة تهيئة صور الأقراص
│       ├── screen-apk-manager.jpg         # لقطة مدير APK (أسماء مموّهة)
│       └── screen-settings.jpg            # لقطة شاشة الإعدادات
├── docs/
│   ├── PORT-GUIDE.md                      # شرح موسّع للمنافذ وحل المشاكل الشائعة
│   └── PRIVACY-CHECKLIST.md               # قائمة تحقق الخصوصية وتمويه المسارات والصور
└── src/
    ├── demo-port.html                     # صفحة HTML تفاعلية لتجربة اختيار المنفذ
    └── sample-config.json                 # نموذج إعدادات عام خالٍ من البيانات الشخصية
```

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

### ج) صفحة تجربة اختيار المنفذ التفاعلية (`src/demo-port.html`)

بإمكانك فتح الملف المرفق [`src/demo-port.html`](src/demo-port.html) مباشرة في أي متصفح لتجربة تغيير رقم المنفذ ووضع الاتصال (`--local` مقابل LAN) والحصول على أمر التشغيل الجاهز.

---

## 7. روابط GIF خارجية للشرح البصري (بدون ملفات GIF محلية)

التزاماً بعدم وضع أي ملفات `.gif` داخل الأرشيف، يمكنك الاستفادة من **روابط GIF خارجية مباشرة** في صفحة GitHub لإضافة لمسة حيوية للشرح:

<div align="center">

![حركة توضيحية لتشغيل الأوامر في الطرفية](https://media.giphy.com/media/xULW8jLxnHL9wcYsko/giphy.gif)

</div>

```markdown
<!-- مثال لإضافة رابط GIF خارجي إضافي -->
![معاينة طرفية متحركة](https://media.giphy.com/media/6pUBXVTai18Iw/giphy.gif)
```

> يمكنك استبدال الرابط بأي رابط GIF مباشر آخر (مثلاً تسجيل شاشة قصير لخطوات Termux ترفعه كـ URL خارجي دون تضخيم حجم المستودع أو الـ ZIP).

---

## 8. أسئلة شائعة (FAQ) وملاحظات الأمان

- **لماذا ننفّذ `termux-setup-storage` أولاً؟**  
  لأن Termux لا يملك صلاحية قراءة `/sdcard/Android/7rubWEB-main` افتراضياً دون منح إذن التخزين.
- **كيف أتأكد أن الروت (Root) مفعّل قبل التشغيل؟**  
  نفّذ `su` ثم `id`؛ يجب أن ترى `uid=0(root)`.
- **هل يعمل التطبيق بدون روت؟**  
  نعم، لكن تقتصر صلاحياته على المجلدات المسموح بها في Termux ولن تتوفر ميزات `/data` أو التثبيت الصامت لملفات APK.
- **كيف أحافظ على الخصوصية قبل نشر المستودع؟**  
  راجع [قائمة تحقق الخصوصية](docs/PRIVACY-CHECKLIST.md) المرفقة في مجلد `docs/`.

---

<div align="center">

**تم إعداد وتحديث حزمة التوثيق هذه لمشروع FileVault (`7rubWEB / AnTool Suite`) — جميع الصور داخل `assets/images/` ثابتة وخالية من ملفات GIF المحلية.**

</div>
