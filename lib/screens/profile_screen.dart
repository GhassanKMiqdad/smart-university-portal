import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/local_profile.dart';
import '../theme/portal_theme.dart';
import '../widgets/custom_button.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/section_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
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
    missingMessage: 'No personal email is configured.',
    failureMessage: 'Could not open an email app.',
  );

  Future<void> _phone(BuildContext context) => _openContact(
    context,
    phoneLink(profilePhone),
    missingMessage: 'No personal phone number is configured.',
    failureMessage: 'Could not open the phone app.',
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
          _notice(context, 'CV saved.');
        }
      } catch (_) {
        if (context.mounted) {
          _notice(context, 'Could not save the CV.');
        }
      }
      return;
    }
    await _openContact(
      context,
      cvLink(profileCvUrl),
      missingMessage: 'No CV has been added to this profile.',
      failureMessage: 'Could not open the CV link.',
    );
  }

  Future<void> _website(BuildContext context) => _openContact(
    context,
    universityWebsite,
    missingMessage: 'No university website is configured.',
    failureMessage: 'The university website could not open. www.alaqsa.edu.ps',
  );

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
                                  ? 'Student portrait placeholder'
                                  : 'Student portrait',
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    profileName.isEmpty
                                        ? exampleName
                                        : profileName,
                                    style: type.headlineMedium?.copyWith(
                                      fontSize: 22,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  _ProfileLine(
                                    icon: Icons.school_outlined,
                                    text: major,
                                  ),
                                  _ProfileLine(
                                    icon: Icons.account_balance_outlined,
                                    text: university,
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
                  title: 'About Me',
                  icon: Icons.person_outline_rounded,
                  highlight: true,
                  child: Text(
                    profileBio.isEmpty ? exampleBio : profileBio,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.46,
                      color: muted,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                SectionHeading(
                  title: 'Technical Skills',
                  icon: Icons.code_rounded,
                  trailing: Text(
                    'Coursework',
                    style: const TextStyle(fontSize: 11, color: muted),
                  ),
                ),
                const SizedBox(height: 5),
                Wrap(
                  spacing: 5,
                  runSpacing: 1,
                  children: [
                    for (final (label, art) in profileSkills)
                      Chip(
                        avatar: PortalArt(art, size: 17),
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 2),
                        labelPadding: const EdgeInsets.symmetric(horizontal: 2),
                        shape: const StadiumBorder(),
                        backgroundColor: panel,
                        side: const BorderSide(color: Color(0xff93c6af)),
                        label: Text(
                          label,
                          style: const TextStyle(fontSize: 11),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                SectionHeading(
                  title: 'Certificates',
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
                            'No certificates added.',
                            style: const TextStyle(fontSize: 12, color: muted),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Wrap(
                    spacing: 5,
                    runSpacing: 5,
                    children: [
                      for (final certificate in profileCertificates)
                        Chip(label: Text(certificate)),
                    ],
                  ),
                const SizedBox(height: 8),
                SectionHeading(title: 'Contact Me', icon: Icons.send_outlined),
                const SizedBox(height: 5),
                LayoutBuilder(
                  builder: (context, constraints) {
                    const gap = 8.0;
                    final width = (constraints.maxWidth - gap) / 2;
                    final actions = [
                      ('Email', Icons.mail_outline, _email),
                      ('Phone', Icons.phone_outlined, _phone),
                      ('University Website', Icons.language_rounded, _website),
                      ('Download CV', Icons.download_rounded, _cv),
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
  );
}
