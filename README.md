# Smart University Portal

تطبيق Flutter لواجب Assignment 03 في جامعة الأقصى. الواجهة إنجليزية باتجاه LTR، مع اسم الجامعة بالعربية والإنجليزية في الترويسة. الأقسام الخمسة تعرض الترحيب والإحصائيات، الخدمات، التقنيات، المشاريع، والملف الشخصي وأزرار التواصل.

[ورقة الواجب](docs/Assignment_03.pdf) · [مطابقة البنود مع الكود](docs/ACCEPTANCE.md) · [التصميم قبل وبعد](docs/screenshots/design-comparison.jpg)

[تحميل نسخة Android العامة لأجهزة ARM64](https://github.com/GhassanKMiqdad/smart-university-portal/raw/refs/heads/submission-apk/Smart-University-Portal-Assignment03-arm64.apk)

## تشغيل Android على Windows

استخدم JDK 21 مثبتًا، وهو الإصدار الذي نجح معه البناء على Flutter 3.50.1. بدأ التحقق بـ JDK 21 مع Gradle 8.12 وAGP 8.9.1. بعد تصحيح Java، فرض Flutter حدًا أدنى أحدث لـ Gradle، وفشل البناء أيضًا عند تجاوز الفحص وعند تجربة الحدود الدنيا وحدها. إعدادات المشروع الحالية مجرّبة مع Gradle 9.5.0 وAGP 9.3.1 وKotlin 2.4.20. إعدادات `sourceCompatibility` و`targetCompatibility` و`jvmTarget` تخص هدف الترجمة. يختار Flutter وAndroid Studio الـ JDK المستخدم لتشغيل Gradle.

1. اعرض الإعداد السابق وسجّل قيمة `jdk-dir` إن ظهرت. أدخل مسار مجلد JDK المثبت الذي يحتوي `bin\java.exe`، وتأكد أن أمر الإصدار يعرض Java 21.

   ```powershell
   flutter config --list | Tee-Object -FilePath "$env:TEMP\flutter-config-before.txt"
   $Jdk = Read-Host 'Path to your installed JDK 21'
   & "$Jdk\bin\java.exe" -version
   ```

2. اختر نفس المسار في Android Studio من **File → Settings → Build, Execution, Deployment → Build Tools → Gradle → Gradle JDK**. اضبطه أيضًا لأوامر Flutter إذا أظهر `flutter doctor -v` أنها تستخدم Java 25 أو JDK مختلفًا.

   ```powershell
   $env:JAVA_HOME = $Jdk
   flutter config "--jdk-dir=$Jdk"
   flutter doctor -v
   ```

   يغيّر `flutter config --jdk-dir` إعداد Flutter العام لدى مستخدم Windows. للتراجع، أعد إدخال المسار السابق. إذا كان الإعداد غير معيّن، استخدم `flutter config '--jdk-dir='`. احتفظ بمسار جهازك في الإعدادات المحلية.

3. من جذر المشروع أوقف عمليات Gradle القديمة، وتأكد من Java في سطري `Launcher JVM` و`Daemon JVM`، ثم شغّل المحاكي.

   ```powershell
   Push-Location android
   .\gradlew.bat --stop
   .\gradlew.bat --version
   Pop-Location
   flutter pub get
   flutter devices
   flutter run -d emulator-5554
   ```

   إذا عرض `flutter devices` معرفًا مختلفًا للمحاكي، استخدم المعرف الظاهر. يتطلب بناء Android وجود Android SDK وNDK 28.2.13676358.

## بيانات الطالب

ملف [lib/data/local_profile.dart](lib/data/local_profile.dart) يجمع التخصص ومجالات الدراسة والشهادات والبيانات الافتراضية. مرّر البيانات الشخصية عند التشغيل أو البناء من ملف JSON محلي، مثل `profile.local.json`.

```json
{
  "PROFILE_NAME": "",
  "PROFILE_BIO": "",
  "PROFILE_EMAIL": "",
  "PROFILE_PHONE": "",
  "PROFILE_PORTRAIT": "",
  "PROFILE_CV_URL": "",
  "PROFILE_CV_ASSET": ""
}
```

```powershell
flutter run -d emulator-5554 --dart-define-from-file=profile.local.json
```

أدخل الهاتف بصيغة دولية تبدأ بـ `+`. يمكن أن يكون `PROFILE_CV_URL` رابط HTTPS. لإضافة صورة أو PDF داخل نسخة خاصة، ضع الملف ضمن `assets/`، صرّح بمساره تحت `flutter.assets` في `pubspec.yaml`، واستعمل نفس المسار في `PROFILE_PORTRAIT` أو `PROFILE_CV_ASSET`. زر السيرة في Android يحفظ ملف PDF المرفق عبر نافذة حفظ النظام. احتفظ بالملفات الشخصية ونسخة البناء المخصصة في مساحة خاصة، لأن مستلم الـAPK يستطيع قراءة البيانات المضمّنة فيه.

## التحقق

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
flutter build apk --target-platform android-arm64 --split-per-abi
```

على Flutter 3.50.1 يظهر تنبيه معلوماتي لاستيراد `package:flutter/material.dart`. بقي الاستيراد للحفاظ على عناصر Material الموجودة وتوافق المشروع مع Flutter 3.35.7. يمكن تشغيل `flutter analyze --no-fatal-infos` ليعرض هذه التنبيهات مع إبقاء الأخطاء والتحذيرات مؤثرة على نتيجة الأمر.

لإعادة لقطات المتصفح، ابنِ الويب وشغّله محليًا، ثم استعمل سكربت Playwright الموجود.

```sh
flutter build web --no-web-resources-cdn --no-wasm-dry-run
python -m http.server 3000 --bind 127.0.0.1 --directory build/web
# In a second terminal:
python tool/browser_verify.py
```

[أصول التصميم الأصلية](design/REFERENCES.md) · [مصادر الصور والخطوط](docs/ASSET_MANIFEST.md)
