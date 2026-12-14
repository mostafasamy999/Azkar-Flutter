import 'package:flutter/material.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';

class SettingsReminderTile extends StatelessWidget {
  const SettingsReminderTile({
    super.key,
    required this.title,
    required this.time,
    required this.enabled,
    required this.onToggle,
    required this.onPickTime,
  });

  final String title;
  final TimeOfDay time;
  final bool enabled;
  final ValueChanged<bool> onToggle;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final period = time.hour >= 12 ? 'PM' : 'AM';
    final h = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final m = time.minute.toString().padLeft(2, '0');
    final formatted = '$h:$m $period'.replaceArabicNumbers();

    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onPickTime,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: context.text.bodyMedium?.copyWith(color: colors.text),
                  ),
                  Text(
                    formatted,
                    style: context.text.bodySmall?.copyWith(
                      color: enabled ? colors.accent : colors.muted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Switch(
            value: enabled,
            activeThumbColor: colors.accent,
            onChanged: onToggle,
          ),
        ],
      ),
    );
  }
}
