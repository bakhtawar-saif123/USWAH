import 'package:flutter/material.dart';
import 'app_bottom_nav.dart';
import 'image_panel.dart';
import 'primary_button.dart';
import 'uswah_theme.dart';

class FeaturePage extends StatelessWidget {
  const FeaturePage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.sections,
    required this.buttonLabel,
    required this.nextRoute,
    this.image,
    this.activeTab,
    this.showBack = true,
    this.note,
    this.footer,
    this.onNext,
  });

  final String title;
  final String subtitle;
  final List<String> sections;
  final String buttonLabel;
  final String nextRoute;
  final String? image;
  final String? activeTab;
  final bool showBack;
  final String? note;
  final Widget? footer;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: UswahColors.cream,
    bottomNavigationBar: activeTab == null ? null : SizedBox(height: 66, child: AppBottomNav(active: activeTab!)),
    body: SafeArea(
      child: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
          child: Row(children: [
            if (showBack)
              IconButton(
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
                onPressed: () => Navigator.maybePop(context),
                icon: const Icon(Icons.arrow_back, color: UswahColors.purple),
              )
            else
              const SizedBox(width: 36),
            const Spacer(),
            const Text('USWAH', style: TextStyle(letterSpacing: 2, color: UswahColors.green, fontWeight: FontWeight.w700)),
            const Spacer(),
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
              onPressed: () => Navigator.pushNamed(context, '/settings'),
              icon: const Icon(Icons.settings_outlined, color: UswahColors.green),
            ),
          ]),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: UswahText.heading(size: 27)),
              const SizedBox(height: 8),
              Text(subtitle, style: UswahText.body(size: 13)),
              if (image != null) ...[
                const SizedBox(height: 18),
                ImagePanel(assetPath: image!, height: 190),
              ],
              const SizedBox(height: 20),
              ...sections.map((s) => Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 11),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: UswahColors.border),
                ),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.spa_outlined, color: UswahColors.green, size: 19),
                  const SizedBox(width: 10),
                  Expanded(child: Text(s, style: UswahText.body(size: 13, color: UswahColors.text))),
                ]),
              )),
              if (note != null) ...[
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(color: UswahColors.paleSage, borderRadius: BorderRadius.circular(12)),
                  child: Text(note!, style: UswahText.body(size: 11, color: UswahColors.green)),
                ),
              ],
              const SizedBox(height: 20),
              PrimaryButton(
                label: buttonLabel,
                onPressed: onNext ?? () => Navigator.pushNamed(context, nextRoute),
              ),

              if (footer != null) ...[
                const SizedBox(height: 12),
                footer!,
              ],

              const SizedBox(height: 14),
            ]),
          ),
        ),
      ]),
    ),
  );
}
