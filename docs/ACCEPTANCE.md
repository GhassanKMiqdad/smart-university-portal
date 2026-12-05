# مطابقة Assignment 03

[ورقة التكليف الأصلية](Assignment_03.pdf) · [مقارنة التصميم قبل وبعد](screenshots/design-comparison.jpg)

| المتطلب | موضع التنفيذ |
|---|---|
| شعار الجامعة واسمها والوصف وقلب التفعيل والإلغاء | [main.dart](../lib/main.dart) و[home_screen.dart](../lib/screens/home_screen.dart). القلب يستعمل `setState()`. |
| 6 بطاقات إحصاء | [home_screen.dart](../lib/screens/home_screen.dart) و[info_card.dart](../lib/widgets/info_card.dart). العناوين والأرقام التجريبية في [catalog.dart](../lib/data/catalog.dart). |
| 8 خدمات مع زر إجراء | [services_screen.dart](../lib/screens/services_screen.dart) و[service_card.dart](../lib/widgets/service_card.dart). يفتح الزر إرشادات محاكاة من [catalog_detail.dart](../lib/widgets/catalog_detail.dart). |
| 10 تقنيات في شبكة | [technologies_screen.dart](../lib/screens/technologies_screen.dart) و[GridView في catalog_screen.dart](../lib/screens/catalog_screen.dart). |
| 10 مشاريع في قائمة قابلة للتمرير | [projects_screen.dart](../lib/screens/projects_screen.dart) يستخدم `ListView` و[ProjectTile](../lib/widgets/project_tile.dart). العنوان يوضح أنها أمثلة لمشاريع طلابية. |
| صورة الطالب واسمه وتخصصه ونبذته وشرائح المهارات والشهادات | [profile_screen.dart](../lib/screens/profile_screen.dart). البيانات القابلة للتعديل في [local_profile.dart](../lib/data/local_profile.dart). |
| البريد والهاتف والموقع وتحميل السيرة | [profile_screen.dart](../lib/screens/profile_screen.dart) يعيد استخدام [CustomButton](../lib/widgets/custom_button.dart) للأزرار الأربعة. حفظ ملف PDF محليًا على Android ينفذه [MainActivity.kt](../android/app/src/main/kotlin/ps/edu/alaqsa/smart_university_portal/MainActivity.kt). |
| الهيكل والعناصر القابلة لإعادة الاستخدام | مجلدا `screens` و`widgets` منفصلان. المكونات الخمسة هي `CustomButton` و`InfoCard` و`ServiceCard` و`SectionCard` و`ProjectTile`. استُخدمت `SingleChildScrollView` و`ListView` و`GridView` و`Row` و`Column` و`Expanded` فعليًا. |

الواجهة إنجليزية باتجاه من اليسار إلى اليمين، ويظهر اسم الجامعة بالعربية والإنجليزية في الترويسة. حافظت المقارنة عند 390 × 700 على تنسيق الأقسام والبطاقات والتنقل. التغيّر المرئي في الترويسة وموضع تأثير اللمعان السابق على إطار صورة الملف الشخصي.

أرقام الإحصائيات والمشاريع أمثلة محاكاة. تعرض النسخة العامة صورة رمزية واسمًا افتراضيًا وحالة واضحة للبيانات غير المتوفرة. راجعت ورقة Assignment 03، ولم أجد ملفات Lab 4 وLab 5 في المشروع أو الأرشيف المرفق.

## التحقق المنفذ

- تنسيق Dart، والتحليل، و14 اختبارًا على Flutter 3.35.7. مرّ التحليل دون ملاحظات.
- تحليل Flutter 3.50.1 وDart 3.14.0 أظهر تنبيهات معلوماتية لاستيراد Material الموجود. نجحت الاختبارات الأربعة عشر على هذا الإصدار أيضًا.
- تحقّق اختبار النسخة الخاصة من اسم الطالب وزر الهاتف، ومن أن زر السيرة يعلن الحفظ بعد إشارة نجاح الحفظ فقط.
- فحص Chromium الشاشات الخمس على عروض الهاتف والوضع الأفقي وسطح المكتب، وقدّم لقطات المقارنة دون أخطاء متصفح أو طلبات أصول خارجية.
- بنى Flutter 3.50.1 ملف APK موقّعًا لمعمارية ARM64 (17.2 MB) باستخدام JDK 21.0.13 وGradle 9.5.0 وAGP 9.3.1 وKotlin 2.4.20. البناء والتحقق من التوقيع تمّا في البيئة السحابية. تجربة التثبيت والتشغيل على محاكي أو هاتف تبقى مطلوبة محليًا.
