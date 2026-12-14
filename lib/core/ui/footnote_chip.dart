import 'package:flutter/material.dart';

import '../theme/app_radius.dart';
import '../theme/context_ext.dart';
import '../utils/Utils.dart';

class FootnoteChip extends StatelessWidget {
  const FootnoteChip({
    super.key,
    required this.number,
    this.onTap,
  });

  final String number;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.goldSoft,
      borderRadius: BorderRadius.circular(AppRadius.sm),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
            horizontal: 6,
            vertical: 1,
          ),
          child: Text(
            '($number)'.replaceArabicNumbers(),
            style: context.text.labelSmall?.copyWith(
              color: colors.gold,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
