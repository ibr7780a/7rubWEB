#!/usr/bin/env bash
# make_readme_media.sh
# يستخرج صورًا ثابتة (PNG) وعروضًا متحركة (GIF) آمنة للخصوصية من فيديو تسجيل الشاشة
# بحيث يتخطّى تلقائيًا جميع المقاطع التي تعرض أسماء التطبيقات، الصور الشخصية، أو عنوان IP.
#
# الاستخدام في Termux أو Linux:
#   pkg install ffmpeg -y   # (مرة واحدة فقط في Termux)
#   chmod +x make_readme_media.sh
#   ./make_readme_media.sh "Screen_Recording_20261228_193043_Chrome Beta.mp4"

set -euo pipefail

VIDEO="${1:-}"
if [[ -z "$VIDEO" || ! -f "$VIDEO" ]]; then
  echo "❌ الرجاء تمرير مسار ملف الفيديو الصحيح، مثال:"
  echo "   ./make_readme_media.sh \"Screen_Recording.mp4\""
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "❌ أداة ffmpeg غير مثبّتة. ثبّتها بالأمر: pkg install ffmpeg -y"
  exit 1
fi

mkdir -p assets/gifs assets/screens

make_gif() {
  local start="$1"
  local dur="$2"
  local out="$3"
  echo "🎬 إنشاء $out ($start لمدة ${dur}ث)..."
  ffmpeg -y -v error -ss "$start" -t "$dur" -i "$VIDEO" \
    -vf "fps=10,scale=360:-1:flags=lanczos,split[s0][s1];[s0]palettegen=max_colors=128[p];[s1][p]paletteuse=dither=bayer" \
    "$out"
}

make_png() {
  local ts="$1"
  local out="$2"
  echo "🖼️  استخراج $out عند اللحظة $ts..."
  ffmpeg -y -v error -ss "$ts" -i "$VIDEO" -frames:v 1 -q:v 2 "$out"
}

# === المقاطع الآمنة فقط (تم استبعاد قوائم التطبيقات، مجلد الكاميرا، وعنوان IP) ===

# 1. شاشة قفل FileVault برمز PIN
make_gif "00:00:00" "4" "assets/gifs/01_login.gif"
make_png "00:00:01"     "assets/screens/01_pin_lock.png"

# 2. تصفح مجلد الجذر Root وفتح حزمة APK نظامية كأرشيف ZIP
make_gif "00:00:22" "8" "assets/gifs/02_root_apk_inspect.gif"
make_png "00:00:11"     "assets/screens/02_root_browser.png"

# 3. فتح صورة القرص file.img بوضع Live R/W ونافذة التهيئة (EXT4 / exFAT / F2FS)
make_gif "00:02:00" "8" "assets/gifs/03_img_mount_format.gif"

# 4. استوديو الصور ومحول الصوت (بدون بيانات شخصية)
make_png "00:02:09"     "assets/screens/03_photos_studio.png"
make_png "00:02:10"     "assets/screens/04_audio_converter.png"

# 5. تبديل الثيمات وأنماط الزجاج
make_gif "00:02:58" "15" "assets/gifs/04_themes_glass.gif"

echo "✅ تم بنجاح! الملفات الجاهزة داخل مجلد assets/"
echo "ℹ️ تم تخطّي المقاطع التالية لحماية خصوصيتك:"
echo "   - 00:36–00:57 (مجلد /data/app وأسماء الحزم)"
echo "   - 01:02–01:15 (الصور الشخصية في DCIM/Camera)"
echo "   - 01:19–01:50 (مجلدات Backups وAppManager)"
echo "   - 02:24–02:38 (قوائم التطبيقات المثبتة)"
echo "   - 02:47–02:49 (معلومات الجهاز وعنوان IP المحلي)"
