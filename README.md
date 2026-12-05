# Smart University Portal

تطبيق Flutter لواجب Assignment 03 في جامعة الأقصى. الواجهة إنجليزية باتجاه LTR، مع اسم الجامعة بالعربية والإنجليزية في الترويسة. الأقسام الخمسة تعرض الترحيب والإحصائيات، الخدمات، التقنيات، المشاريع، والملف الشخصي وأزرار التواصل.

[تحميل نسخة Android العامة لأجهزة ARM64](https://github.com/GhassanKMiqdad/smart-university-portal/raw/refs/heads/submission-apk/Smart-University-Portal-Assignment03-arm64.apk)

## تشغيل Android على Windows

بُني التطبيق باستخدام Flutter 3.50.1 وJDK 21. يحتاج البناء أيضًا إلى Android SDK 36 وNDK 28.2.13676358.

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

3. شغّل المحاكي، ثم نفّذ الأوامر من جذر المشروع.

   ```powershell
   flutter pub get
   flutter devices
   flutter run -d emulator-5554
   ```

   إذا عرض `flutter devices` معرفًا مختلفًا للمحاكي، استخدم المعرف الظاهر.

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

[مصادر الصور والخطوط](docs/ASSET_MANIFEST.md)
