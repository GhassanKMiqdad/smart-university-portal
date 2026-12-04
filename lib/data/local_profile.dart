import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/portal_strings.dart';

const exampleName = TextPair('Student Name', 'اسم الطالب');
const major = TextPair('Networks and Mobile', 'شبكات وموبايل');
const university = TextPair('Al-Aqsa University', 'جامعة الأقصى');
const portalName = TextPair(
  'Smart University Portal',
  'البوابة الجامعية الذكية',
);
const exampleBio = TextPair(
  'A Networks and Mobile student at Al-Aqsa University.',
  'طالب في تخصص شبكات وموبايل في جامعة الأقصى.',
);
const profileName = TextPair(
  String.fromEnvironment('PROFILE_NAME'),
  String.fromEnvironment('PROFILE_NAME_AR'),
);
const profileBio = String.fromEnvironment('PROFILE_BIO');
const profilePortrait = String.fromEnvironment('PROFILE_PORTRAIT');
const profileCertificates = <TextPair>[];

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

class LocalProfile {
  const LocalProfile({this.name = '', this.bio = ''});

  factory LocalProfile.load(SharedPreferences preferences) => LocalProfile(
    name: preferences.getString('profile-name') ?? '',
    bio: preferences.getString('profile-bio') ?? profileBio,
  );

  final String name;
  final String bio;

  String nameOf(BuildContext context) {
    final localized = profileName.of(context);
    if (localized.isNotEmpty) return localized;
    final other = isArabic(context) ? profileName.en : profileName.ar;
    if (other.isNotEmpty) return other;
    return name.isEmpty ? exampleName.of(context) : name;
  }
}
