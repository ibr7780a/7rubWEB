<div align="center" dir="rtl">

# 🗂️ FileVault (AnPhone / AnTool)

**لوحة تحكم ومدير ملفات متكامل لهواتف أندرويد ذات صلاحيات الروت (Root)، يعمل مباشرة عبر المتصفح من خلال Termux وPython.**

[![Python](https://img.shields.io/badge/Python-3.x-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
[![Android](https://img.shields.io/badge/Android-Root%20%7C%20Termux-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://termux.dev/)
[![Version](https://img.shields.io/badge/Version-2.1.0-eab308?style=for-the-badge)](#)
[![API](https://img.shields.io/badge/API-100%2B%20Endpoints-0ea5e9?style=for-the-badge)](#نظرة-عامة-على-الواجهة-البرمجية-api)
[![Privacy](https://img.shields.io/badge/Privacy-PIN%20%26%20Local%20Mode-22c55e?style=for-the-badge)](#الحماية-والخصوصية)

![FileVault Banner](assets/banner.png)

</div>

<div dir="rtl">

## 📖 نبذة عن التطبيق

**FileVault** (المعروف داخليًا باسم **AnTool / AnPhone**) هو خادم ويب محلي مكتوب بلغة **Python** (بملف تشغيل رئيسي واحد `antool.py` مدعوم بقواعد بيانات `SQLite` ومكتبات `HTML/CSS/JS`) يحوّل هاتفك الأندرويد المزوّد بالروت إلى مركز متقدم لإدارة الملفات، فحص حزم التطبيقات، تركيب صور الأقراص (`.img` و`androidfs.bin`)، معالجة الصور والصوت، ومراقبة أداء النظام لحظيًا — كل ذلك من خلال متصفح الإنترنت (على الهاتف نفسه أو من حاسوبك على نفس شبكة Wi-Fi).

---

## 📑 جدول المحتويات

- [المميزات المرتّبة وما يمكنك فعله](#-المميزات-المرتّبة-وما-يمكنك-فعله)
- [لقطات الشاشة والعروض المتحركة (GIFs)](#-لقطات-الشاشة-والعروض-المتحركة-gifs)
- [خريطة شجرة الملفات](#-خريطة-شجرة-الملفات)
- [خريطة مسارات الوصول في أندرويد](#-خريطة-مسارات-الوصول-في-أندرويد)
- [ما هو الـ Port؟ (شرح مبسّط)](#-ما-هو-الـ-port-شرح-مبسّط)
- [التثبيت والتشغيل والأوامر المستخدمة](#-التثبيت-والتشغيل-والأوامر-المستخدمة)
- [نظرة عامة على الواجهة البرمجية (API)](#-نظرة-عامة-على-الواجهة-البرمجية-api)
- [الحماية والخصوصية (وإنشاء GIFs آمنة)](#-الحماية-والخصوصية)

---

## ✨ المميزات المرتّبة وما يمكنك فعله

### 1. إدارة الملفات والتبويبات المتعددة
- **تصفح متعدد التبويبات (Multi-Tab):** افتح أكثر من مجلد أو أرشيف في وقت واحد (مثل `/sdcard` و`/system` و`file.img`) وتنقل بينها بسهولة.
- **طريقتا عرض مرنتان:** عرض القائمة (**List**) مع عرض صلاحيات لينكس الرقمية/الرمزية (`drwxrwx---`) أو عرض الشبكة (**Grid**) مع معاينة مصغرات الصور.
- **عمليات كاملة على الملفات:** إنشاء، نسخ، نقل، تكرار، إعادة تسمية، ضغط (`ZIP`)، استخراج، رفع وتنزيل، تعديل الصلاحيات (`chmod / chown`)، وتعديل النصوص والأكواد مباشرة.
- **أدوات جماعية:** إعادة تسمية جماعية (**Batch Rename**) وتعديل صلاحيات جماعي (**Batch Permissions**).
- **السجل والمفضلة:** سجل عمليات قابل للتصفية (الكل، الوسائط، الفيديو، الصوت) مع ميزة الإشارات المرجعية (**Bookmarks**).

### 2. الوصول العميق للنظام والروت (Root & Disk Images)
- **استكشاف الجذر والنظام:** وصول كامل إلى `/` و`/system` و`/data` و`/vendor` مع إعادة التركيب التلقائي للقراءة والكتابة (**Auto-mount RW**) وخيار **Overlay fallback** للأقسام المحمية مثل `EROFS`.
- **فحص وتركيب صور الأقراص (`androidfs.bin` / `.img`):** فتح ملفات صور الأقراص مباشرة بصيغة **Live R/W** أو كأرشيف، والتحقق من سلامتها، ومزامنة التغييرات (**Sync**).
- **تهيئة الصور (Format Image):** دعم أنظمة الملفات `EXT4` و`EXT2` و`EXT3` و`F2FS` و`exFAT` و`FAT32` من واجهة مرئية مباشرة.
- **اكتشاف ذكي للذاكرة الخارجية (`sdcard.py`):** 4 خطط فحص تلقائية (`mountinfo` و`/storage` و`sm list-volumes` و`/sys/block`) لاكتشاف بطاقة `microSD`.

### 3. فحص حزم APK والأرشيفات
- **تصفح APK كأرشيف ZIP:** افتح أي ملف `.apk` في تبويب مستقل لاستعراض `AndroidManifest.xml` و`classes.dex` و`assets` و`res` دون الحاجة لفك الضغط يدويًا.
- **تثبيت صامت بالروت:** تثبيت أو تحديث ملفات APK مباشرة عبر `pm install -r` عند توفر صلاحيات الروت، أو تنزيلها عبر إشعار المتصفح.

### 4. استوديو الوسائط والمحولات المدمجة
- **استوديو الصور (Photos):** تغيير الحجم (**Resize**) مع أوضاع `Smart Crop` و`Fit & Pad` و`Force Stretch`، الدمج (**Stitch**)، استخراج النص (**OCR**)، والتقسيم (**Split**).
- **محول الصوت (Audio):** التحويل بين `MP3` و`AAC` و`M4A` و`OPUS` و`OGG` و`WAV` و`FLAC` مع التحكم في `Bit depth` و`Sample rate` و`Channels` والقص (**Trim**) ومعادل الصوت (**Equalizer**).
- **محولات إضافية:** محول فيديو ومحول صور مدمجان من القائمة الجانبية/السفلية.

### 5. التحكم في الجهاز والمراقبة اللحظية (System Telemetry)
- **مراقبة حية للموارد:** عرض استهلاك المعالج (**CPU**)، الذاكرة (**RAM**)، سرعة الشبكة (**Down/Up**)، حالة البطارية ودرجة الحرارة ومدة التشغيل (**Uptime**).
- **أقسام التخزين:** شريط استخدام مفصّل لكل قسم مع عرض نوع نظام الملفات (`erofs` / `f2fs` / `ext4`).
- **إدارة المستخدمين والتطبيقات:** قسم خاص لإدارة مستخدمي أندرويد (**Users Manager**) وإدارة التطبيقات والخدمات (**Apps & Services**) والفحص التشخيصي (**Diagnostics**) والسجلات الحية (**Logs**).

### 6. التخصيص البصري الكامل
- **17 نمط تصميم (Themes)** بالوضعين الداكن والفاتح: `FileVault`, `Classic`, `Skeuomorphism`, `Retro Y2K`, `Aero Glass`, `Blur`, `Frosted Glass`, `Decorative Glass`, `Liquid Glass`, `Flat Design`, `Minimalism`, `Material 3`, `Neumorphism`, `Claymorphism`, `Bento Grid`, `Aurora Glow`, `Neubrutalism`, `3D & Spatial`.
- **تأثيرات زجاجية متقدمة:** `Off`, `Blur`, `Frost`, `Liquid`, `Aero` مع تحكم بدرجة الضبابية والتوهج والوضع الأسود الكامل لشاشات **AMOLED**.
- **مرونة التنقل:** التبديل الفوري بين الشريط السفلي (**Bottom dock**) والقائمة الجانبية (**Side drawer**)، مع تحكم بحجم الخط والأيقونات، انحناء الحواف، وموضع الزر العائم (**FAB**).
- **أوضاع الأداء:** `Low CPU` و`Balanced` و`High Res` لتناسب جميع الهواتف.

---

## 🖼️ لقطات الشاشة والعروض المتحركة (GIFs)

> **حماية للخصوصية:** تم تصميم هذا الدليل بحيث لا يعرض أي أسماء تطبيقات شخصية أو صور خاصة أو عنوان IP محلي. يمكنك توليد الصور والـ GIFs الآمنة مباشرة من تسجيل الشاشة عبر السكربت المرفق `make_readme_media.sh` (انظر قسم [إنشاء GIFs آمنة](#-إنشاء-صور-وgifs-آمنة-بدون-كشف-خصوصيتك)).

### عروض متحركة مقترحة (GIFs)

| العرض | الملف المدمج | الوصف |
| :--- | :--- | :--- |
| **تسجيل الدخول** | `![Login](assets/gifs/01_login.gif)` | فتح قفل FileVault باستخدام رمز PIN المكوّن من 10 أرقام |
| **فحص APK وRoot** | `![APK](assets/gifs/02_root_apk_inspect.gif)` | تصفح الجذر وفتح حزمة APK نظامية كأرشيف ZIP داخل تبويب مستقل |
| **صور الأقراص `.img`** | `![Mount](assets/gifs/03_img_mount_format.gif)` | تركيب `file.img` بوضع Live R/W وفتح نافذة التهيئة (EXT4 / exFAT / F2FS) |
| **الثيمات والزجاج** | `![Themes](assets/gifs/04_themes_glass.gif)` | تبديل الأنماط البصرية وتأثيرات الزجاج والانتقال بين Bottom Dock وSide Drawer |

### صور ثابتة مقترحة (Screenshots)

<p align="center">
  <img src="assets/screens/01_pin_lock.png" width="22%" alt="شاشة القفل" />
  <img src="assets/screens/02_root_browser.png" width="22%" alt="متصفح الجذر" />
  <img src="assets/screens/03_photos_studio.png" width="22%" alt="استوديو الصور" />
  <img src="assets/screens/04_audio_converter.png" width="22%" alt="محول الصوت" />
</p>

---

## 🌳 خريطة شجرة الملفات

فيما يلي البنية الفعلية الكاملة لمجلد المشروع `AnPhone`:

```text
AnPhone/
├── antool.py                  # الخادم الرئيسي والمحرك المتكامل (HTTP API + Root + Tools + Web App)
├── db.py                      # طبقة التخزين المستمر عبر قاعدة بيانات SQLite
├── antool.db                  # ملف قاعدة البيانات (الإعدادات، السجل، الإشارات المرجعية)
├── icons.py                   # مكتبة أيقونات SVG الاحتياطية (تعمل 100% دون إنترنت)
├── sdcard.py                  # كاشف بطاقات microSD الذكي (4 خطط: A, B, C, D)
└── static/                    # ملفات الواجهة الأمامية (HTML / CSS / JS)
    ├── index.html             # هيكل واجهة FileVault
    ├── style.css              # التصميم الأساسي، الثيمات، والتأثيرات الزجاجية
    ├── app.js                 # منطق التطبيق الأساسي وإدارة التبويبات والملفات
    ├── addons.js              # الإضافات المتقدمة والأدوات المساعدة
    └── icons/                 # 29 أيقونة SVG عالية الدقة تعمل محليًا
        ├── apps.svg           ├── archive.svg        ├── audio.svg
        ├── back.svg           ├── bookmark.svg       ├── check.svg
        ├── chevron.svg        ├── close.svg          ├── code.svg
        ├── download.svg       ├── edit.svg           ├── file.svg
        ├── folder.svg         ├── history.svg        ├── home.svg
        ├── image.svg          ├── internal.svg       ├── lock.svg
        ├── plus.svg           ├── refresh.svg        ├── sdcard.svg
        ├── search.svg         ├── settings.svg       ├── star.svg
        ├── system.svg         ├── trash.svg          ├── upload.svg
        ├── users.svg          └── video.svg
```

> **ملاحظة:** عند التشغيل الأول، ينشئ التطبيق مجلد بياناته وحالته تلقائيًا داخل: `~/.antool/` (في Termux عادةً: `/data/data/com.termux/files/home/.antool`).

---

## 🗺️ خريطة مسارات الوصول في أندرويد

| المسار | الصلاحية المطلوبة | الاستخدام داخل التطبيق |
| :--- | :--- | :--- |
| `/sdcard` | قياسية / Termux | التخزين الداخلي (`DCIM`, `Download`, `Documents`, `Music`, `Movies`, `Pictures`) |
| `/` | Root | الجذر الكامل للنظام والوصول إلى الأقسام الأساسية |
| `/system` | Root | ملفات النظام والتطبيقات المثبتة مسبقًا (مع دعم Auto-mount RW) |
| `/data` | Root | بيانات النظام وحزم التطبيقات |
| `/storage` | قياسية / Root | نقاط تركيب الذاكرة الداخلية وبطاقات `microSD` الخارجية |
| `~/.antool` | Termux | ملفات حالة التطبيق، الإعدادات، والمجلدات المؤقتة لتركيب صور الأقراص |

---

## 🔌 ما هو الـ Port؟ (شرح مبسّط)

![Port Explanation](assets/port_diagram.png)

تخيّل أن **عنوان IP** لهاتفك (مثل `192.168.x.x` أو `127.0.0.1`) هو **عنوان المبنى**، بينما رقم **الـ Port (المنفذ)** هو **رقم الشقة أو الباب** الذي يستقبل عليه التطبيق الطلبات.

- عندما تشغّل FileVault على المنفذ `9000` مثلًا:
  - من **نفس الهاتف** عبر المتصفح: `http://127.0.0.1:9000`
  - من **حاسوب أو هاتف آخر على نفس شبكة Wi-Fi**: `http://<عنوان-IP-لهاتفك>:9000`
- **ماذا يحدث إذا لم تحدّد Port؟** يختار `antool.py` تلقائيًا منفذًا عشوائيًا بين **`10000` و`65000`** ويطبعه في شاشة Termux مع رمز الدخول **PIN**.
- **متى تستخدم `--local`؟** لإلزام الخادم بالاستماع على `127.0.0.1` فقط، بحيث لا يمكن لأي جهاز آخر على شبكة Wi-Fi الوصول إليه — وهو الخيار الأكثر أمانًا.

---

## 🚀 التثبيت والتشغيل والأوامر المستخدمة

### المتطلبات الأساسية
- هاتف أندرويد مزوّد بصلاحيات **Root** (موصى به لتفعيل كامل المزايا).
- تطبيق **Termux** المثبّت مع `python`.

```bash
# تحديث الحزم وتثبيت Python
pkg update && pkg upgrade -y
pkg install python -y
```

### أوامر التشغيل (من `antool.py`)

```bash
# 1. التشغيل التفاعلي العادي (يطلب Port و PIN أو يولّدهما تلقائيًا)
python antool.py

# 2. التشغيل على منفذ محدد (مثال: 9000)
python antool.py --port 9000

# 3. التشغيل المحلي الآمن فقط (يمنع الوصول من الأجهزة الأخرى على الشبكة)
python antool.py --local --port 9000

# 4. وضع التطوير (خدمة ملف HTML خارجي مباشرة في الذاكرة)
python antool.py --dev static/index.html

# 5. دمج واجهة HTML داخل ملف antool.py نفسه
python antool.py --embed static/index.html

# 6. تشغيل الاختبارات المدمجة للتأكد من سلامة الخادم (لا يحتاج روت)
python antool.py --selftest

# 7. تفعيل وضع التصحيح لعرض تفاصيل الأخطاء في الطرفية
python antool.py --debug --port 9000
```

---

## ⚙️ نظرة عامة على الواجهة البرمجية (API)

يضم `antool.py` أكثر من **100 مسار API** منظّمة حسب الوظيفة، محمية بجلسة دخول مدتها **12 ساعة** بعد التحقق من رمز PIN:

| المجموعة | أبرز المسارات | الوظيفة |
| :--- | :--- | :--- |
| **المصادقة والجلسة** | `/api/login`, `/api/logout`, `/api/ping`, `/api/state` | الدخول برمز PIN وإدارة الجلسة وحالة التطبيق |
| **تصفح وإدارة الملفات** | `/api/list`, `/api/read`, `/api/save`, `/api/mkdir`, `/api/copy`, `/api/move`, `/api/rename`, `/api/delete`, `/api/search` | جميع عمليات إدارة الملفات والبحث |
| **الرفع والتنزيل والضغط** | `/api/upload`, `/api/download`, `/api/zip`, `/api/dlzip`, `/api/dltar`, `/api/fs/zip-extract` | نقل الملفات وضغطها واستخراجها |
| **صور الأقراص والأرشيفات** | `/api/archive/mount`, `/api/archive/unmount`, `/api/archive/sync`, `/api/archive/format`, `/api/afs/verify` | تركيب وتهيئة ملفات `.img` و`androidfs.bin` |
| **الأدوات والوسائط** | `/api/photos`, `/api/audio`, `/api/convert`, `/api/apkinfo`, `/api/apk/install` | معالجة الصور والصوت وإدارة APK |
| **النظام والتحكم** | `/api/system`, `/api/telemetry`, `/api/mounts`, `/api/remount`, `/api/users`, `/api/apps`, `/api/diagnostics`, `/api/logs` | المراقبة الحية وإدارة المستخدمين والتطبيقات |
| **السجل والمفضلة والأيقونات** | `/api/history`, `/api/bookmarks`, `/api/icons`, `/api/sdcard` | إدارة السجل والإشارات والأيقونات وبطاقة الذاكرة |

---

## 🔒 الحماية والخصوصية

### نصائح أمان عند استخدام التطبيق
1. استخدم الخيار **`--local`** دائمًا إذا كنت تستخدم التطبيق على هاتفك فقط.
2. اختر رمز **PIN / كلمة مرور** قوية عند تشغيل الخادم، خصوصًا عند استخدامه عبر شبكة Wi-Fi عامة أو مشتركة.
3. فعّل خيار **Confirm Before Delete** من الإعدادات لتجنّب الحذف غير المقصود.
4. انتبه قبل نشر أي لقطة شاشة أو تسجيل فيديو: تأكد من **إخفاء أسماء تطبيقاتك، صورك الخاصة، وعنوان IP المحلي**.

### إنشاء صور وGIFs آمنة بدون كشف خصوصيتك

يمكنك تشغيل السكربت المرفق **`make_readme_media.sh`** في Termux (بعد تثبيت `pkg install ffmpeg`) لاستخراج اللقطات والـ GIFs **من المقاطع الآمنة فقط** في تسجيل الشاشة، مع تخطّي جميع اللحظات التي تظهر فيها تطبيقاتك أو صورك أو عنوان IP تلقائيًا!

```bash
chmod +x make_readme_media.sh
./make_readme_media.sh "Screen_Recording_20261228_193043_Chrome Beta.mp4"
```

---

## 📄 الترخيص

يمكنك وضع رخصة المشروع المناسبة لك هنا (مثل `MIT License`).

</div>
