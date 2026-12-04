import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';

const services = [
  CatalogItem(
    'registration',
    TextPair('Registration', 'التسجيل'),
    TextPair(
      'Plan courses and review enrollment steps.',
      'خطط لمساقاتك وراجع خطوات التسجيل.',
    ),
    TextPair(
      'Review your study plan, check prerequisites and identify timetable conflicts before contacting the registrar.',
      'راجع خطتك الدراسية ومتطلبات المساقات وتعارضات الجدول قبل التواصل مع دائرة التسجيل.',
    ),
  ),
  CatalogItem(
    'advising',
    TextPair('Advising', 'الإرشاد الأكاديمي'),
    TextPair(
      'Prepare for a meeting with your advisor.',
      'استعد للقاء مرشدك الأكاديمي.',
    ),
    TextPair(
      'Bring your study plan and a shortlist of questions about prerequisites, academic progress and elective courses.',
      'أحضر خطتك الدراسية وقائمة أسئلة حول المتطلبات والتقدم الأكاديمي والمساقات الاختيارية.',
    ),
  ),
  CatalogItem(
    'learning',
    TextPair('E-Learning', 'التعلم الإلكتروني'),
    TextPair(
      'Organize lectures, assignments and course materials.',
      'نظم محاضراتك وواجباتك ومواد المساقات.',
    ),
    TextPair(
      'Keep an offline checklist of readings and deadlines. Use the official platform for course materials and submissions.',
      'احتفظ بقائمة للقراءات والمواعيد. استخدم المنصة الرسمية لتحميل مواد المساق وتسليم الواجبات.',
    ),
  ),
  CatalogItem(
    'library',
    TextPair('Library', 'المكتبة'),
    TextPair(
      'Learn how to find and borrow resources.',
      'تعرف على طرق البحث عن المصادر واستعارتها.',
    ),
    TextPair(
      'Have the title, author or ISBN ready, and check borrowing and renewal rules with the library.',
      'جهز عنوان الكتاب أو اسم المؤلف أو ردمك وتحقق من قواعد الإعارة والتجديد لدى المكتبة.',
    ),
  ),
  CatalogItem(
    'exams',
    TextPair('Exams', 'الامتحانات'),
    TextPair(
      'Review exam preparation and timetable guidance.',
      'راجع إرشادات الاستعداد للامتحانات والجدول.',
    ),
    TextPair(
      'Confirm the room and time using the official exam schedule. Bring your student identification and any permitted materials.',
      'تحقق من القاعة والوقت في الجدول الرسمي وأحضر هويتك الجامعية والمواد المسموح بها.',
    ),
  ),
  CatalogItem(
    'scholarships',
    TextPair('Scholarships', 'المنح الدراسية'),
    TextPair(
      'Understand eligibility and supporting documents.',
      'تعرف على شروط الأهلية والوثائق المطلوبة.',
    ),
    TextPair(
      'For each scholarship, compare eligibility, required documents and deadlines. Check current awards with student affairs.',
      'قارن شروط الأهلية والوثائق والمواعيد لكل منحة وتحقق من المنح الحالية لدى شؤون الطلبة.',
    ),
  ),
  CatalogItem(
    'certificates',
    TextPair('Certificates', 'الشهادات'),
    TextPair(
      'Review common academic document requests.',
      'راجع الطلبات الشائعة للوثائق الأكاديمية.',
    ),
    TextPair(
      'Identify the type of document you need, its required language and the recipient before contacting the registrar.',
      'حدد نوع الوثيقة المطلوبة ولغتها والجهة المستلمة قبل التواصل مع دائرة التسجيل.',
    ),
  ),
  CatalogItem(
    'complaints',
    TextPair('Complaints', 'الشكاوى'),
    TextPair(
      'Prepare information for student support.',
      'جهز معلوماتك قبل التواصل مع دعم الطلبة.',
    ),
    TextPair(
      'Write a concise summary with dates, the office involved and the resolution you are seeking. Use an official channel for sensitive information.',
      'اكتب ملخصًا يضم التواريخ والجهة المعنية والحل المطلوب. استخدم قناة رسمية للمعلومات الحساسة.',
    ),
  ),
];

const technologies = [
  CatalogItem(
    'flutter',
    TextPair('Flutter', 'فلاتر'),
    TextPair(
      'Cross-platform interface development.',
      'تطوير واجهات متعددة المنصات.',
    ),
  ),
  CatalogItem(
    'dart',
    TextPair('Dart', 'دارت'),
    TextPair(
      'The programming language behind Flutter.',
      'لغة البرمجة المستخدمة في فلاتر.',
    ),
  ),
  CatalogItem(
    'java',
    TextPair('Java', 'جافا'),
    TextPair(
      'Object-oriented application development.',
      'تطوير التطبيقات بالبرمجة كائنية التوجه.',
    ),
  ),
  CatalogItem(
    'python',
    TextPair('Python', 'بايثون'),
    TextPair(
      'Scripting, automation and data analysis.',
      'البرمجة النصية والأتمتة وتحليل البيانات.',
    ),
  ),
  CatalogItem(
    'database',
    TextPair('Database', 'قواعد البيانات'),
    TextPair(
      'Model, store and query data.',
      'نمذجة البيانات وتخزينها والاستعلام عنها.',
    ),
  ),
  CatalogItem(
    'web',
    TextPair('Web Development', 'تطوير الويب'),
    TextPair(
      'Responsive and accessible websites.',
      'بناء مواقع متجاوبة وسهلة الوصول.',
    ),
  ),
  CatalogItem(
    'networking',
    TextPair('Networking', 'الشبكات'),
    TextPair(
      'Protocols and connected systems.',
      'البروتوكولات والأنظمة المتصلة.',
    ),
  ),
  CatalogItem(
    'ai',
    TextPair('AI', 'الذكاء الاصطناعي'),
    TextPair('Models that learn from examples.', 'نماذج تتعلم من الأمثلة.'),
  ),
  CatalogItem(
    'cybersecurity',
    TextPair('Cybersecurity', 'الأمن السيبراني'),
    TextPair('Protect information and systems.', 'حماية المعلومات والأنظمة.'),
  ),
  CatalogItem(
    'cloud',
    TextPair('Cloud Computing', 'الحوسبة السحابية'),
    TextPair('Scalable computing and storage.', 'حوسبة وتخزين قابلان للتوسع.'),
  ),
];

const projects = [
  CatalogItem(
    'sofra',
    TextPair('Sofra', 'سفرة'),
    TextPair('A mobile food ordering concept.', 'فكرة تطبيق لطلب الطعام.'),
  ),
  CatalogItem(
    'vision',
    TextPair('AI Vision Assistant', 'مساعد الرؤية الذكي'),
    TextPair(
      'An accessible image description concept.',
      'فكرة لوصف الصور بصورة ميسرة.',
    ),
  ),
  CatalogItem(
    'ai_learning',
    TextPair('AI Learning Platform', 'منصة التعلم الذكية'),
    TextPair(
      'Practice activities tailored to a learner.',
      'تمارين تتكيف مع المتعلم.',
    ),
  ),
  CatalogItem(
    'finance',
    TextPair('AI Finance', 'المالية الذكية'),
    TextPair('An illustrative spending dashboard.', 'لوحة توضيحية للنفقات.'),
  ),
  CatalogItem(
    'goalzone',
    TextPair('GoalZone', 'غول زون'),
    TextPair(
      'A mobile football fixture explorer.',
      'تطبيق جوال لاستكشاف مباريات كرة القدم.',
    ),
  ),
  CatalogItem(
    'commerce',
    TextPair('Smart E-Commerce', 'التجارة الإلكترونية الذكية'),
    TextPair('A storefront and cart prototype.', 'نموذج لمتجر وسلة مشتريات.'),
  ),
  CatalogItem(
    'library_project',
    TextPair('Library Management', 'إدارة المكتبة'),
    TextPair(
      'A circulation and catalog prototype.',
      'نموذج للفهرسة وإدارة الإعارة.',
    ),
  ),
  CatalogItem(
    'cowork',
    TextPair('Smart Co-Working', 'العمل المشترك الذكي'),
    TextPair(
      'A shared workspace booking concept.',
      'فكرة لحجز مساحات العمل المشتركة.',
    ),
  ),
  CatalogItem(
    'nesthire',
    TextPair('NestHire', 'نِست هاير'),
    TextPair(
      'An AI recruitment workflow concept.',
      'فكرة لتنظيم سير التوظيف بدعم الذكاء الاصطناعي.',
    ),
  ),
  CatalogItem(
    'portal',
    TextPair('Smart University Portal', 'البوابة الجامعية الذكية'),
    TextPair(
      'A bilingual student portal concept.',
      'فكرة لبوابة طلابية ثنائية اللغة.',
    ),
  ),
];

const stats = [
  (TextPair('Students', 'الطلبة'), 2500, 'home_students'),
  (TextPair('Courses', 'المساقات'), 120, 'home_courses'),
  (TextPair('Departments', 'الأقسام'), 8, 'home_departments'),
  (TextPair('Instructors', 'المدرسون'), 85, 'home_instructors'),
  (TextPair('Laboratories', 'المختبرات'), 15, 'home_labs'),
  (TextPair('Graduation Rate', 'نسبة التخرج'), 95, 'home_graduation'),
];
