import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/portal_strings.dart';

const exampleName = TextPair('Student Name', 'اسم الطالب');
const major = TextPair('Software Engineering', 'هندسة البرمجيات');
const university = TextPair('Al-Aqsa University', 'جامعة الأقصى');
const portalName = TextPair(
  'Smart University Portal',
  'البوابة الجامعية الذكية',
);
const exampleBio = TextPair(
  'A software engineering student interested in accessible interfaces, mobile development, and practical projects that support campus life.',
  'طالب هندسة برمجيات مهتم بالواجهات الميسرة وتطوير تطبيقات الجوال والمشاريع العملية التي تدعم الحياة الجامعية.',
);
final universityWebsite = Uri.https('www.alaqsa.edu.ps');

class LocalProfile {
  const LocalProfile({this.name = '', this.bio = ''});

  factory LocalProfile.load(SharedPreferences preferences) => LocalProfile(
    name: preferences.getString('profile-name') ?? '',
    bio: preferences.getString('profile-bio') ?? '',
  );

  final String name;
  final String bio;

  Future<void> save(SharedPreferences preferences) async {
    await preferences.setString('profile-name', name);
    await preferences.setString('profile-bio', bio);
  }
}
