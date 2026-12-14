import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_radius.dart';
import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_card.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/app_top_bar.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/generated/l10n.dart';

class AboutContentWidget extends StatelessWidget {
  const AboutContentWidget({
    super.key,
    required this.onOpenFacebook,
  });

  final VoidCallback onOpenFacebook;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final colors = context.colors;

    return Column(
      children: [
        AppTopBar(title: s.aboutHeader, showBack: true),
        Expanded(
          child: ListView(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSpacing.lg,
              AppSpacing.sm,
              AppSpacing.lg,
              AppSpacing.xxxl,
            ),
            children: [
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ReadingText(text: s.aboutIntro),
                    const SizedBox(height: AppSpacing.md),
                    AppSoftCard(
                      child: Text(
                        s.aboutAuthorName,
                        style: context.text.titleLarge?.copyWith(
                          color: colors.accent,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    ReadingText(text: s.aboutOutro),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: colors.accentFg,
                  minimumSize: const Size.fromHeight(48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                ),
                onPressed: onOpenFacebook,
                icon: const Icon(Icons.public_rounded),
                label: Text(s.aboutFacebookButton),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
