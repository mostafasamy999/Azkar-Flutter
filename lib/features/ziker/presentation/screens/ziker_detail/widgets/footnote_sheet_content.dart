import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';

class FootnoteSheetContent extends StatelessWidget {
  const FootnoteSheetContent({
    super.key,
    required this.isnad,
  });

  final String isnad;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
      child: ReadingText(
        text: isnad.trim(),
        color: context.colors.text,
      ),
    );
  }
}
