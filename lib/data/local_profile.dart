// Public defaults. Put personal values in a separate build configuration.
const portalName = 'Smart University Portal';
const university = 'Al-Aqsa University';
const universityArabic = 'جامعة الأقصى';
const major = 'Networks and Mobile';

const profileName = String.fromEnvironment('PROFILE_NAME');
const profileBio = String.fromEnvironment('PROFILE_BIO');
const profilePortrait = String.fromEnvironment('PROFILE_PORTRAIT');
const profileCertificates = <String>[];

const exampleName = 'Student Name';
const exampleBio = 'A Networks and Mobile student at Al-Aqsa University.';

const profileSkills = [
  ('Networking', 'networking'),
  ('Mobile Development', 'flutter'),
  ('Flutter', 'flutter'),
  ('Dart', 'dart'),
];

const profileEmail = String.fromEnvironment('PROFILE_EMAIL');
const profilePhone = String.fromEnvironment('PROFILE_PHONE');
const profileCvUrl = String.fromEnvironment('PROFILE_CV_URL');
const profileCvAsset = String.fromEnvironment('PROFILE_CV_ASSET');

final universityWebsite = Uri.https('www.alaqsa.edu.ps');

Uri? emailLink(String email) {
  final address = email.trim();
  if (!RegExp(r'^[^\s@,;?:#]+@[^\s@,;?:#]+$').hasMatch(address)) {
    return null;
  }
  return Uri(scheme: 'mailto', path: address);
}

Uri? phoneLink(String phone) {
  final number = phone.replaceAll(RegExp(r'[\s().-]'), '');
  if (!RegExp(r'^\+?[0-9]{3,15}$').hasMatch(number)) return null;
  return Uri(scheme: 'tel', path: number);
}

Uri? cvLink(String value) {
  final uri = Uri.tryParse(value.trim());
  if (uri == null ||
      uri.scheme != 'https' ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty) {
    return null;
  }
  return uri;
}
