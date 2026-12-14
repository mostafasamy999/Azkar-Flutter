import 'package:flutter/material.dart';

import '../theme/context_ext.dart';
import '../utils/Utils.dart';

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.completed,
    required this.total,
    this.size = 40,
  });

  final int completed;
  final int total;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final progress = total <= 0 ? 0.0 : (completed / total).clamp(0.0, 1.0);
    final isDone = total > 0 && completed >= total;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: progress,
            strokeWidth: 3.5,
            backgroundColor: colors.border,
            valueColor: AlwaysStoppedAnimation<Color>(
              isDone ? colors.gold : colors.accent,
            ),
          ),
          if (isDone)
            Icon(Icons.check_rounded, size: size * 0.45, color: colors.gold)
          else
            Text(
              '$completed/$total'.replaceArabicNumbers(),
              style: context.text.labelSmall?.copyWith(
                fontSize: 10,
                color: colors.text,
              ),
            ),
        ],
      ),
    );
  }
}
