import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../animations/portal_motion.dart';
import '../data/local_profile.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/custom_button.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/section_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.preferences});

  final SharedPreferences preferences;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late LocalProfile _profile = LocalProfile.load(widget.preferences);

  Future<void> _edit() async {
    final updated = await showDialog<LocalProfile>(
      context: context,
      builder: (_) => _ProfileEditor(profile: _profile),
    );
    if (!mounted || updated == null) return;
    setState(() => _profile = updated);
    try {
      await updated.save(widget.preferences);
    } catch (_) {
      if (mounted) {
        _notice(
          context.tr(
            'Your changes are available for this session. Saving failed.',
            'التغييرات متاحة في هذه الجلسة. تعذر حفظها.',
          ),
        );
      }
    }
  }

  void _notice(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _openContact(
    Uri? uri, {
    required String missingMessage,
    required String failureMessage,
  }) async {
    if (uri == null) {
      _notice(missingMessage);
      return;
    }
    try {
      if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        return;
      }
    } catch (_) {
      // The platform can refuse the link or have no handler for it.
    }
    if (mounted) _notice(failureMessage);
  }

  Future<void> _email() => _openContact(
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

  Future<void> _phone() => _openContact(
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

  Future<void> _cv() => _openContact(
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

  Future<void> _website() => _openContact(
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
    ('Flutter', 'flutter'),
    ('Dart', 'dart'),
    ('Python', 'python'),
    ('Java', 'java'),
    ('SQL', 'database'),
    ('HTML', 'web'),
    ('AI', 'ai'),
    ('Web', 'web'),
    ('Data', 'database'),
    ('Cloud', 'cloud'),
  ];

  @override
  Widget build(BuildContext context) {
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
                                    _profile.name.isEmpty
                                        ? exampleName.of(context)
                                        : _profile.name,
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
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            CustomButton(
                              label: context.tr(
                                'Download CV',
                                'تحميل السيرة الذاتية',
                              ),
                              icon: Icons.download_rounded,
                              primary: true,
                              compact: true,
                              onPressed: _cv,
                            ),
                            CustomButton(
                              label: context.tr('Edit Profile', 'تعديل الملف'),
                              icon: Icons.edit_outlined,
                              compact: true,
                              onPressed: _edit,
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
                    _profile.bio.isEmpty
                        ? exampleBio.of(context)
                        : _profile.bio,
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
                    context.tr('Sample skills', 'مهارات توضيحية'),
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
                          label: Text(switch (tag) {
                            'Web' => context.tr(tag, 'ويب'),
                            'Data' => context.tr(tag, 'بيانات'),
                            'Cloud' => context.tr(tag, 'الحوسبة السحابية'),
                            _ => tagLabel(context, tag),
                          }, style: const TextStyle(fontSize: 11)),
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
                    final columns =
                        MediaQuery.textScalerOf(context).scale(12) > 18 ? 2 : 3;
                    const gap = 8.0;
                    final buttonWidth =
                        (constraints.maxWidth - gap * (columns - 1)) / columns;
                    return Wrap(
                      spacing: gap,
                      runSpacing: gap,
                      children: [
                        SizedBox(
                          width: buttonWidth,
                          child: _ContactTile(
                            label: context.tr('Email', 'البريد'),
                            icon: Icons.mail_outline,
                            onTap: _email,
                          ),
                        ),
                        SizedBox(
                          width: buttonWidth,
                          child: _ContactTile(
                            label: context.tr('Phone', 'الهاتف'),
                            icon: Icons.phone_outlined,
                            onTap: _phone,
                          ),
                        ),
                        SizedBox(
                          width: buttonWidth,
                          child: _ContactTile(
                            label: context.tr(
                              'University Website',
                              'موقع الجامعة',
                            ),
                            icon: Icons.language_rounded,
                            onTap: _website,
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

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => DepthTap(
    onTap: onTap,
    child: GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 47, minHeight: 55),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 19, color: warm),
            const SizedBox(height: 5),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11.5, height: 1.2),
            ),
          ],
        ),
      ),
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

class _ProfileEditor extends StatefulWidget {
  const _ProfileEditor({required this.profile});

  final LocalProfile profile;

  @override
  State<_ProfileEditor> createState() => _ProfileEditorState();
}

class _ProfileEditorState extends State<_ProfileEditor> {
  late final _name = TextEditingController(text: widget.profile.name);
  late final _bio = TextEditingController(text: widget.profile.bio);

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.tr('Edit Profile', 'تعديل الملف')),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            context.tr(
              'Changes are saved on this device.',
              'تُحفظ التغييرات على هذا الجهاز.',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _name,
            maxLength: 60,
            decoration: InputDecoration(
              labelText: context.tr('Display name', 'الاسم المعروض'),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _bio,
            minLines: 2,
            maxLines: 4,
            maxLength: 350,
            decoration: InputDecoration(
              labelText: context.tr('Biography', 'النبذة الشخصية'),
            ),
          ),
        ],
      ),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.tr('Cancel', 'إلغاء')),
      ),
      CustomButton(
        primary: true,
        label: context.tr('Save', 'حفظ'),
        onPressed: () => Navigator.pop(
          context,
          LocalProfile(name: _name.text.trim(), bio: _bio.text.trim()),
        ),
      ),
    ],
  );
}
