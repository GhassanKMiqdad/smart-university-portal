import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../animations/portal_motion.dart';
import '../data/local_profile.dart';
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

  @override
  Widget build(BuildContext context) {
    final type = Theme.of(context).textTheme;
    return SingleChildScrollView(
      key: const PageStorageKey('profile'),
      padding: const EdgeInsets.fromLTRB(14, 6, 14, 115),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GlassCard(
            highlight: true,
            child: Stack(
              alignment: AlignmentDirectional.centerEnd,
              children: [
                const PositionedDirectional(
                  end: -4,
                  bottom: -22,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: .35,
                      child: PortalArt('campus', size: 143),
                    ),
                  ),
                ),
                Row(
                  children: [
                    _Portrait(
                      label: context.tr(
                        'Student portrait placeholder',
                        'صورة طالب بديلة',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _profile.name.isEmpty
                                ? exampleName.of(context)
                                : _profile.name,
                            style: type.headlineMedium,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            major.of(context),
                            style: const TextStyle(color: warm),
                          ),
                          Text(
                            university.of(context),
                            style: const TextStyle(color: mint),
                          ),
                          const SizedBox(height: 8),
                          CustomButton(
                            label: context.tr('Edit Profile', 'تعديل الملف'),
                            icon: Icons.edit_outlined,
                            onPressed: _edit,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          SectionCard(
            title: context.tr('About Me', 'نبذة عني'),
            icon: Icons.person_outline_rounded,
            child: Text(
              _profile.bio.isEmpty ? exampleBio.of(context) : _profile.bio,
            ),
          ),
          const SizedBox(height: 13),
          SectionCard(
            title: context.tr('Technical Skills', 'المهارات التقنية'),
            icon: Icons.code_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('Sample skills', 'مهارات توضيحية'),
                  style: const TextStyle(color: mint),
                ),
                const SizedBox(height: 7),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    for (final (index, (tag, art)) in [
                      ('Flutter', 'flutter'),
                      ('Dart', 'dart'),
                      ('Python', 'python'),
                      ('Java', 'java'),
                      ('SQL', 'database'),
                      ('HTML', 'web'),
                    ].indexed)
                      Reveal(
                        order: index,
                        child: Chip(
                          avatar: PortalArt(art, size: 23),
                          backgroundColor: emerald,
                          side: const BorderSide(color: Color(0xff5e9c85)),
                          label: Text(tagLabel(context, tag)),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          GoldSweep(
            child: SectionCard(
              title: context.tr('Certificates', 'الشهادات'),
              icon: Icons.workspace_premium_outlined,
              highlight: true,
              child: Row(
                children: [
                  const PortalArt('certificates', size: 62),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.tr(
                        'No verified certificates added.',
                        'لم تُضف شهادات موثقة.',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 13),
          SectionCard(
            title: context.tr('Contact Me', 'تواصل معي'),
            icon: Icons.alternate_email_rounded,
            child: Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                CustomButton(
                  label: context.tr('Email', 'البريد الإلكتروني'),
                  icon: Icons.mail_outline,
                  onPressed: () => _notice(
                    context.tr(
                      'No personal email is configured.',
                      'لم يتم إضافة بريد إلكتروني شخصي.',
                    ),
                  ),
                ),
                CustomButton(
                  label: context.tr('Phone', 'الهاتف'),
                  icon: Icons.phone_outlined,
                  onPressed: () => _notice(
                    context.tr(
                      'No personal phone number is configured.',
                      'لم يتم إضافة رقم هاتف شخصي.',
                    ),
                  ),
                ),
                CustomButton(
                  label: context.tr('University Website', 'موقع الجامعة'),
                  icon: Icons.language_rounded,
                  onPressed: _website,
                ),
                CustomButton(
                  label: context.tr('Download CV', 'تحميل السيرة الذاتية'),
                  icon: Icons.download_rounded,
                  primary: true,
                  onPressed: () => _notice(
                    context.tr(
                      'No CV has been added to this profile.',
                      'لم تُضف سيرة ذاتية إلى هذا الملف.',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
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
        width: 91,
        height: 113,
        decoration: BoxDecoration(
          gradient: const RadialGradient(
            center: Alignment.topRight,
            colors: [Color(0xff529686), emerald, deep],
          ),
          border: Border.all(color: warm, width: 1.6),
          boxShadow: const [
            BoxShadow(color: Color(0x55d4af37), blurRadius: 16),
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
