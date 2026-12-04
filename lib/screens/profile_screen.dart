import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../animations/portal_motion.dart';
import '../data/local_profile.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/section_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.preferences});

  final SharedPreferences preferences;
  static const _documents = MethodChannel('smart_university_portal/documents');

  void _notice(BuildContext context, String message) =>
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _openContact(
    BuildContext context,
    Uri? uri, {
    required String missingMessage,
    required String failureMessage,
  }) async {
    if (uri == null) {
      _notice(context, missingMessage);
      return;
    }
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {
      // The platform can refuse the link or have no handler for it.
    }
    if (context.mounted) _notice(context, failureMessage);
  }

  Future<void> _email(BuildContext context) => _openContact(
    context,
    emailLink(profileEmail),
    missingMessage: context.tr(
      'No personal email is configured.',
      'لم يتم إضافة بريد إلكتروني شخصي.',
    ),
    failureMessage: context.tr(
      'Could not open an email app.',
      'تعذر فتح تطبيق البريد الإلكتروني.',
    ),
  );

  Future<void> _phone(BuildContext context) => _openContact(
    context,
    phoneLink(profilePhone),
    missingMessage: context.tr(
      'No personal phone number is configured.',
      'لم يتم إضافة رقم هاتف شخصي.',
    ),
    failureMessage: context.tr(
      'Could not open the phone app.',
      'تعذر فتح تطبيق الهاتف.',
    ),
  );

  Future<void> _cv(BuildContext context) async {
    if (profileCvAsset.isNotEmpty &&
        !kIsWeb &&
        defaultTargetPlatform == TargetPlatform.android) {
      try {
        final bytes = await rootBundle.load(profileCvAsset);
        final saved = await _documents.invokeMethod<bool>(
          'saveCv',
          bytes.buffer.asUint8List(bytes.offsetInBytes, bytes.lengthInBytes),
        );
        if (saved == true && context.mounted) {
          _notice(context, context.tr('CV saved.', 'تم حفظ السيرة الذاتية.'));
        }
      } catch (_) {
        if (context.mounted) {
          _notice(
            context,
            context.tr('Could not save the CV.', 'تعذّر حفظ السيرة الذاتية.'),
          );
        }
      }
      return;
    }
    await _openContact(
      context,
      cvLink(profileCvUrl),
      missingMessage: context.tr(
        'No CV has been added to this profile.',
        'لم تُضف سيرة ذاتية إلى هذا الملف.',
      ),
      failureMessage: context.tr(
        'Could not open the CV link.',
        'تعذر فتح رابط السيرة الذاتية.',
      ),
    );
  }

  Future<void> _website(BuildContext context) => _openContact(
    context,
    universityWebsite,
    missingMessage: context.tr(
      'No university website is configured.',
      'لم يضف رابط لموقع الجامعة.',
    ),
    failureMessage: context.tr(
      'The university website could not open. www.alaqsa.edu.ps',
      'تعذر فتح موقع الجامعة. www.alaqsa.edu.ps',
    ),
  );

  static const _skills = [
    (TextPair('Networking', 'الشبكات'), 'networking'),
    (TextPair('Mobile Development', 'تطوير تطبيقات الجوال'), 'flutter'),
    (TextPair('Flutter', 'فلاتر'), 'flutter'),
    (TextPair('Dart', 'دارت'), 'dart'),
  ];

  @override
  Widget build(BuildContext context) {
    final profile = LocalProfile.load(preferences);
    final type = Theme.of(context).textTheme;
    return SingleChildScrollView(
      key: const PageStorageKey('profile'),
      padding: EdgeInsets.only(
        bottom: FloatingNavBar.scrollClearanceOf(context),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: pageGutter),
            child: GlassCard(
              padding: EdgeInsets.zero,
              highlight: true,
              child: Stack(
                children: [
                  const PositionedDirectional(
                    start: 90,
                    end: 0,
                    top: 0,
                    bottom: 0,
                    child: CampusSceneArt(CampusScene.profile),
                  ),
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                          colors: [
                            Color(0xff112e28),
                            Color(0xe4112e28),
                            Color(0x47112e28),
                          ],
                          stops: [0, .52, 1],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _Portrait(
                              label: profilePortrait.isEmpty
                                  ? context.tr(
                                      'Student portrait placeholder',
                                      'صورة طالب بديلة',
                                    )
                                  : context.tr(
                                      'Student portrait',
                                      'صورة الطالب',
                                    ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profile.nameOf(context),
                                    style: type.headlineMedium?.copyWith(
                                      fontSize: 22,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  _ProfileLine(
                                    icon: Icons.school_outlined,
                                    text: major.of(context),
                                  ),
                                  _ProfileLine(
                                    icon: Icons.account_balance_outlined,
                                    text: university.of(context),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(pageGutter, 13, pageGutter, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionCard(
                  title: context.tr('About Me', 'نبذة عني'),
                  icon: Icons.person_outline_rounded,
                  highlight: true,
                  child: Text(
                    profile.bio.isEmpty ? exampleBio.of(context) : profile.bio,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.46,
                      color: muted,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SectionHeading(
                  title: context.tr('Technical Skills', 'المهارات التقنية'),
                  icon: Icons.code_rounded,
                  trailing: Text(
                    context.tr('Coursework', 'مجالات الدراسة'),
                    style: const TextStyle(fontSize: 11, color: muted),
                  ),
                ),
                const SizedBox(height: 5),
                Wrap(
                  spacing: 5,
                  runSpacing: 1,
                  children: [
                    for (final (index, (tag, art)) in _skills.indexed)
                      Reveal(
                        order: index,
                        child: Chip(
                          avatar: PortalArt(art, size: 17),
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 2,
                          ),
                          shape: const StadiumBorder(),
                          backgroundColor: panel,
                          side: const BorderSide(color: Color(0xff93c6af)),
                          label: Text(
                            tag.of(context),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                SectionHeading(
                  title: context.tr('Certificates', 'الشهادات'),
                  icon: Icons.workspace_premium_outlined,
                ),
                const SizedBox(height: 8),
                if (profileCertificates.isEmpty)
                  GlassCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.workspace_premium_outlined,
                          size: 21,
                          color: warm,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            context.tr(
                              'No certificates added.',
                              'لم تُضف شهادات بعد.',
                            ),
                            style: const TextStyle(fontSize: 12, color: muted),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  GoldSweep(
                    child: Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: [
                        for (final certificate in profileCertificates)
                          Chip(label: Text(certificate.of(context))),
                      ],
                    ),
                  ),
                const SizedBox(height: 8),
                SectionHeading(
                  title: context.tr('Contact Me', 'تواصل معي'),
                  icon: Icons.send_outlined,
                ),
                const SizedBox(height: 5),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const gap = 8.0;
                    final width = (constraints.maxWidth - gap) / 2;
                    final actions = [
                      (
                        context.tr('Email', 'البريد الإلكتروني'),
                        Icons.mail_outline,
                        _email,
                      ),
                      (
                        context.tr('Phone', 'الهاتف'),
                        Icons.phone_outlined,
                        _phone,
                      ),
                      (
                        context.tr('University Website', 'موقع الجامعة'),
                        Icons.language_rounded,
                        _website,
                      ),
                      (
                        context.tr('Download CV', 'تحميل السيرة الذاتية'),
                        Icons.download_rounded,
                        _cv,
                      ),
                    ];
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        for (final (label, icon, action) in actions)
                          SizedBox(
                            width: width,
                            child: CustomButton(
                              label: label,
                              icon: icon,
                              primary: icon == Icons.download_rounded,
                              onPressed: () => action(context),
                            ),
                          ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileLine extends StatelessWidget {
  const _ProfileLine({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 3),
    child: Row(
      children: [
        Icon(icon, size: 15, color: warm),
        const SizedBox(width: 6),
        Flexible(
          child: Text(text, style: const TextStyle(fontSize: 12, color: muted)),
        ),
      ],
    ),
  );
}

class _Portrait extends StatelessWidget {
  const _Portrait({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    image: true,
    child: GoldSweep(
      child: Container(
        width: 90,
        height: 98,
        decoration: BoxDecoration(
          gradient: const RadialGradient(
            center: Alignment.topRight,
            colors: [Color(0xff3d6555), panel, deep],
          ),
          border: Border.all(color: const Color(0xff789283)),
          borderRadius: BorderRadius.circular(19),
        ),
        child: profilePortrait.isEmpty
            ? const PortalArt('portrait', size: 82)
            : ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  profilePortrait,
                  fit: BoxFit.cover,
                  excludeFromSemantics: true,
                  errorBuilder: (_, _, _) =>
                      const PortalArt('portrait', size: 82),
                ),
              ),
      ),
    ),
  );
}
