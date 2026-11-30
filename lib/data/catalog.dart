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
    TextPair(
      'Build responsive interfaces from reusable widgets and share Dart code across platforms.',
      'ابنِ واجهات متجاوبة بعناصر قابلة لإعادة الاستخدام وشارك شيفرة دارت عبر المنصات.',
    ),
  ),
  CatalogItem(
    'dart',
    TextPair('Dart', 'دارت'),
    TextPair(
      'The programming language behind Flutter.',
      'لغة البرمجة المستخدمة في فلاتر.',
    ),
    TextPair(
      'Practice types, collections, null safety and asynchronous programming.',
      'تمرن على الأنواع والمجموعات وأمان القيم الفارغة والبرمجة غير المتزامنة.',
    ),
  ),
  CatalogItem(
    'java',
    TextPair('Java', 'جافا'),
    TextPair(
      'Object-oriented application development.',
      'تطوير التطبيقات بالبرمجة كائنية التوجه.',
    ),
    TextPair(
      'Explore classes, interfaces and common data structures in a portable language.',
      'استكشف الأصناف والواجهات وهياكل البيانات الشائعة في لغة قابلة للنقل.',
    ),
  ),
  CatalogItem(
    'python',
    TextPair('Python', 'بايثون'),
    TextPair(
      'Scripting, automation and data analysis.',
      'البرمجة النصية والأتمتة وتحليل البيانات.',
    ),
    TextPair(
      'Use readable scripts to transform datasets, automate tasks and prototype algorithms.',
      'استخدم برامج نصية واضحة لتحويل البيانات وأتمتة المهام وتجربة الخوارزميات.',
    ),
  ),
  CatalogItem(
    'database',
    TextPair('Database', 'قواعد البيانات'),
    TextPair(
      'Model, store and query data.',
      'نمذجة البيانات وتخزينها والاستعلام عنها.',
    ),
    TextPair(
      'Design tables with keys and use SQL to join, filter and summarize data.',
      'صمم جداول ذات مفاتيح واستخدم SQL لربط البيانات وتصفيتها وتلخيصها.',
    ),
  ),
  CatalogItem(
    'web',
    TextPair('Web Development', 'تطوير الويب'),
    TextPair(
      'Responsive and accessible websites.',
      'بناء مواقع متجاوبة وسهلة الوصول.',
    ),
    TextPair(
      'Combine semantic HTML, CSS and JavaScript to build accessible interfaces.',
      'ادمج HTML الدلالي وCSS وجافاسكربت لبناء واجهات سهلة الوصول.',
    ),
  ),
  CatalogItem(
    'networking',
    TextPair('Networking', 'الشبكات'),
    TextPair(
      'Protocols and connected systems.',
      'البروتوكولات والأنظمة المتصلة.',
    ),
    TextPair(
      'Learn how addressing, routing and protocols move information between systems.',
      'تعلم كيف تنقل العنونة والتوجيه والبروتوكولات المعلومات بين الأنظمة.',
    ),
  ),
  CatalogItem(
    'ai',
    TextPair('AI', 'الذكاء الاصطناعي'),
    TextPair('Models that learn from examples.', 'نماذج تتعلم من الأمثلة.'),
    TextPair(
      'Compare model predictions with held-out examples and communicate uncertainty.',
      'قارن تنبؤات النماذج بأمثلة مستقلة ووضح مقدار عدم اليقين.',
    ),
  ),
  CatalogItem(
    'cybersecurity',
    TextPair('Cybersecurity', 'الأمن السيبراني'),
    TextPair('Protect information and systems.', 'حماية المعلومات والأنظمة.'),
    TextPair(
      'Study access controls, software updates, backups and secure design principles.',
      'ادرس التحكم في الوصول وتحديثات البرمجيات والنسخ الاحتياطي ومبادئ التصميم الآمن.',
    ),
  ),
  CatalogItem(
    'cloud',
    TextPair('Cloud Computing', 'الحوسبة السحابية'),
    TextPair('Scalable computing and storage.', 'حوسبة وتخزين قابلان للتوسع.'),
    TextPair(
      'Study how cloud platforms provision compute and storage and how applications monitor their usage.',
      'ادرس كيف تقدم المنصات موارد الحوسبة والتخزين وكيف تراقب التطبيقات استخدامها.',
    ),
  ),
];

const projects = [
  CatalogItem(
    'sofra',
    TextPair('Sofra', 'سفرة'),
    TextPair('A mobile food ordering concept.', 'فكرة تطبيق لطلب الطعام.'),
    TextPair(
      'Browse a sample menu, compare items and prototype an order summary.',
      'تصفح قائمة طعام تجريبية وقارن الأصناف وصمم ملخص الطلب.',
    ),
    category: ProjectCategory.mobile,
    tags: ['Flutter', 'Dart'],
  ),
  CatalogItem(
    'vision',
    TextPair('AI Vision Assistant', 'مساعد الرؤية الذكي'),
    TextPair(
      'An accessible image description concept.',
      'فكرة لوصف الصور بصورة ميسرة.',
    ),
    TextPair(
      'Explore how captions, spoken feedback and confidence indicators can support image exploration.',
      'استكشف كيف تساعد الأوصاف والنطق ومؤشرات الثقة في استكشاف الصور.',
    ),
    category: ProjectCategory.ai,
    tags: ['Python', 'AI'],
  ),
  CatalogItem(
    'ai_learning',
    TextPair('AI Learning Platform', 'منصة التعلم الذكية'),
    TextPair(
      'Practice activities tailored to a learner.',
      'تمارين تتكيف مع المتعلم.',
    ),
    TextPair(
      'Prototype suggested exercises using topic difficulty and learner feedback.',
      'صمم نموذجًا لاقتراح التمارين حسب صعوبة الموضوع وملاحظات المتعلم.',
    ),
    category: ProjectCategory.ai,
    tags: ['Python', 'AI'],
  ),
  CatalogItem(
    'finance',
    TextPair('AI Finance', 'المالية الذكية'),
    TextPair('An illustrative spending dashboard.', 'لوحة توضيحية للنفقات.'),
    TextPair(
      'Categorize synthetic transactions and show spending patterns with charts.',
      'صنف معاملات اصطناعية واعرض أنماط الإنفاق برسوم بيانية.',
    ),
    category: ProjectCategory.data,
    tags: ['Python', 'SQL'],
  ),
  CatalogItem(
    'goalzone',
    TextPair('GoalZone', 'غول زون'),
    TextPair(
      'A mobile football fixture explorer.',
      'تطبيق جوال لاستكشاف مباريات كرة القدم.',
    ),
    TextPair(
      'Explore sample fixtures, schedules and team results in a compact match interface.',
      'استكشف مباريات وجداول ونتائج فرق تجريبية في واجهة مختصرة.',
    ),
    category: ProjectCategory.mobile,
    tags: ['Flutter', 'Dart'],
  ),
  CatalogItem(
    'commerce',
    TextPair('Smart E-Commerce', 'التجارة الإلكترونية الذكية'),
    TextPair('A storefront and cart prototype.', 'نموذج لمتجر وسلة مشتريات.'),
    TextPair(
      'Explore product browsing, accessible filters and a local checkout summary.',
      'استكشف المنتجات والتصفية الميسرة وملخص طلب محلي.',
    ),
    category: ProjectCategory.web,
    tags: ['HTML', 'JavaScript'],
  ),
  CatalogItem(
    'library_project',
    TextPair('Library Management', 'إدارة المكتبة'),
    TextPair(
      'A circulation and catalog prototype.',
      'نموذج للفهرسة وإدارة الإعارة.',
    ),
    TextPair(
      'Model books and loans to explore availability, due dates and returns.',
      'نمذج الكتب والإعارات لتتبع التوفر ومواعيد الإرجاع.',
    ),
    category: ProjectCategory.data,
    tags: ['Java', 'SQL'],
  ),
  CatalogItem(
    'cowork',
    TextPair('Smart Co-Working', 'العمل المشترك الذكي'),
    TextPair(
      'A shared workspace booking concept.',
      'فكرة لحجز مساحات العمل المشتركة.',
    ),
    TextPair(
      'Compare rooms and explore a shared calendar with conflict detection.',
      'قارن الغرف واستكشف تقويمًا مشتركًا يكتشف تعارضات الحجز.',
    ),
    category: ProjectCategory.others,
    tags: ['UX', 'SQL'],
  ),
  CatalogItem(
    'nesthire',
    TextPair('NestHire', 'نِست هاير'),
    TextPair(
      'An AI recruitment workflow concept.',
      'فكرة لتنظيم سير التوظيف بدعم الذكاء الاصطناعي.',
    ),
    TextPair(
      'Prototype a recruiter dashboard for organizing applications and keeping decisions under human review.',
      'صمم لوحة لتنظيم الطلبات وإبقاء قرارات التوظيف تحت المراجعة البشرية.',
    ),
    category: ProjectCategory.ai,
    tags: ['Python', 'AI'],
  ),
  CatalogItem(
    'portal',
    TextPair('Smart University Portal', 'البوابة الجامعية الذكية'),
    TextPair(
      'A bilingual student portal concept.',
      'فكرة لبوابة طلابية ثنائية اللغة.',
    ),
    TextPair(
      'Combine academic services, a technology catalog, project examples and a local profile in one app.',
      'اجمع الخدمات الأكاديمية والتقنيات وأمثلة المشاريع والملف المحلي في تطبيق واحد.',
    ),
    category: ProjectCategory.web,
    tags: ['Flutter', 'Dart'],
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
