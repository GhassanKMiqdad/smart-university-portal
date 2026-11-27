import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../animations/portal_motion.dart';
import '../data/local_profile.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/custom_button.dart';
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

  Future<void> _website() async {
    try {
      if (await launchUrl(
        universityWebsite,
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // Browser or platform may block external navigation.
    }
    if (mounted) {
      _notice(
        context.tr(
          'The university website could not open. www.alaqsa.edu.ps',
          'تعذر فتح موقع الجامعة. www.alaqsa.edu.ps',
        ),
      );
    }
  }

  void _cv() => _notice(
    context.tr(
      'No CV has been added to this profile.',
      'لم تُضف سيرة ذاتية إلى هذا الملف.',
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
      padding: const EdgeInsets.only(bottom: 89),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            children: [
              const Positioned.fill(
                child: PortalArt(
                  'cinematic_campus',
                  size: 120,
                  fit: BoxFit.cover,
                  mirror: true,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentDirectional.centerStart,
                      end: AlignmentDirectional.centerEnd,
                      colors: const [
                        Color(0xff04352c),
                        Color(0xe003322a),
                        Color(0x18033328),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 7, 15, 12),
                child: Row(
                  children: [
                    _Portrait(
                      label: context.tr(
                        'Student portrait placeholder',
                        'صورة طالب بديلة',
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _profile.name.isEmpty
                                ? exampleName.of(context)
                                : _profile.name,
                            style: type.titleMedium?.copyWith(fontSize: 15),
                          ),
                          const SizedBox(height: 4),
                          _ProfileLine(
                            icon: Icons.school,
                            text: major.of(context),
                          ),
                          _ProfileLine(
                            icon: Icons.account_balance,
                            text: university.of(context),
                          ),
                          const SizedBox(height: 4),
                          Wrap(
                            spacing: 5,
                            runSpacing: 2,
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
                                label: context.tr(
                                  'Edit Profile',
                                  'تعديل الملف',
                                ),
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
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionCard(
                  title: context.tr('About Me', 'نبذة عني'),
                  icon: Icons.person_outline_rounded,
                  highlight: true,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _profile.bio.isEmpty
                              ? exampleBio.of(context)
                              : _profile.bio,
                          style: const TextStyle(fontSize: 10, height: 1.27),
                        ),
                      ),
                      const PortalArt('web', size: 51, width: 78),
                    ],
                  ),
                ),
                const SizedBox(height: 7),
                _ProfileMetrics(
                  skills: _skills.length,
                  hasBio: _profile.bio.isNotEmpty,
                ),
                const SizedBox(height: 7),
                SectionHeading(
                  title: context.tr('Technical Skills', 'المهارات التقنية'),
                  icon: Icons.code_rounded,
                  trailing: Text(
                    context.tr('Sample skills', 'مهارات توضيحية'),
                    style: const TextStyle(fontSize: 9, color: mint),
                  ),
                ),
                const SizedBox(height: 2),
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
                          backgroundColor: const Color(0xff196151),
                          side: const BorderSide(color: Color(0xff93c6af)),
                          label: Text(switch (tag) {
                            'Web' => context.tr(tag, 'ويب'),
                            'Data' => context.tr(tag, 'بيانات'),
                            'Cloud' => context.tr(tag, 'الحوسبة السحابية'),
                            _ => tagLabel(context, tag),
                          }, style: const TextStyle(fontSize: 9)),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 7),
                SectionHeading(
                  title: context.tr('Certificates', 'الشهادات'),
                  icon: Icons.workspace_premium_outlined,
                  trailing: Text(
                    context.tr('Examples', 'أمثلة'),
                    style: const TextStyle(fontSize: 9, color: mint),
                  ),
                ),
                const SizedBox(height: 4),
                GoldSweep(
                  child: Row(
                    children: [
                      for (final (index, (art, en, ar)) in [
                        ('python', 'Python basics', 'أساسيات بايثون'),
                        (
                          'flutter',
                          'Mobile apps with Flutter',
                          'تطبيقات الجوال بفلاتر',
                        ),
                        ('ai', 'AI fundamentals', 'أساسيات الذكاء الاصطناعي'),
                      ].indexed) ...[
                        if (index != 0) const SizedBox(width: 5),
                        Expanded(
                          child: GlassCard(
                            highlight: true,
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              children: [
                                PortalArt(art, size: 34, width: 29),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    context.tr(en, ar),
                                    style: const TextStyle(
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.tr(
                    'No verified certificates added.',
                    'لم تُضف شهادات موثقة.',
                  ),
                  style: const TextStyle(fontSize: 9, color: mint),
                ),
                const SizedBox(height: 8),
                Stack(
                  children: [
                    const PositionedDirectional(
                      end: -4,
                      bottom: -12,
                      child: PortalArt('academic', size: 86, width: 111),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionHeading(
                          title: context.tr('Contact Me', 'تواصل معي'),
                          icon: Icons.send_outlined,
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 5,
                          runSpacing: 3,
                          children: [
                            _ContactTile(
                              label: context.tr('Email', 'البريد'),
                              icon: Icons.mail_outline,
                              onTap: () => _notice(
                                context.tr(
                                  'No personal email is configured.',
                                  'لم يتم إضافة بريد إلكتروني شخصي.',
                                ),
                              ),
                            ),
                            _ContactTile(
                              label: context.tr('Phone', 'الهاتف'),
                              icon: Icons.phone_outlined,
                              onTap: () => _notice(
                                context.tr(
                                  'No personal phone number is configured.',
                                  'لم يتم إضافة رقم هاتف شخصي.',
                                ),
                              ),
                            ),
                            _ContactTile(
                              label: context.tr(
                                'University Website',
                                'موقع الجامعة',
                              ),
                              icon: Icons.language_rounded,
                              onTap: _website,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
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
        Icon(icon, size: 12, color: warm),
        const SizedBox(width: 4),
        Flexible(
          child: Text(text, style: const TextStyle(fontSize: 10, color: light)),
        ),
      ],
    ),
  );
}

class _ProfileMetrics extends StatelessWidget {
  const _ProfileMetrics({required this.skills, required this.hasBio});
  final int skills;
  final bool hasBio;

  @override
  Widget build(BuildContext context) {
    final values = [
      (
        Icons.school_rounded,
        '$skills',
        context.tr('Sample skills', 'مهارات نموذجية'),
      ),
      (
        Icons.layers_rounded,
        '${projects.length}',
        context.tr('Projects', 'مشاريع'),
      ),
      (Icons.workspace_premium_outlined, '0', context.tr('Verified', 'موثقة')),
      (
        Icons.badge_outlined,
        hasBio ? '1' : '0',
        context.tr('Personal bio', 'نبذة شخصية'),
      ),
    ];
    return Row(
      children: [
        for (final (i, (icon, value, label)) in values.indexed) ...[
          if (i > 0) const SizedBox(width: 5),
          Expanded(
            child: GlassCard(
              highlight: true,
              padding: const EdgeInsets.all(4),
              child: Row(
                children: [
                  Icon(icon, size: 15, color: warm),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          value,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                        Text(
                          label,
                          style: const TextStyle(fontSize: 8, height: 1.2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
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
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          minWidth: 47,
          minHeight: 40,
          maxWidth: 82,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: light),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 8),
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
        width: 104,
        height: 116,
        decoration: BoxDecoration(
          gradient: const RadialGradient(
            center: Alignment.topRight,
            colors: [Color(0xff529686), emerald, deep],
          ),
          border: Border.all(color: warm, width: 2.1),
          boxShadow: const [
            BoxShadow(color: Color(0xaaffce5b), blurRadius: 15),
          ],
          borderRadius: BorderRadius.circular(19),
        ),
        child: const PortalArt('portrait', size: 82),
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
