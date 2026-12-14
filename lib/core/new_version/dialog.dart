import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import '../theme/app_radius.dart';
import '../theme/context_ext.dart';

class UpdateDialog extends StatelessWidget {
  const UpdateDialog({
    super.key,
    required this.title,
    required this.message,
    required this.onUpdate,
    required this.onLater,
  });

  final String title;
  final String message;
  final VoidCallback onUpdate;
  final VoidCallback onLater;

  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required VoidCallback onUpdate,
    required VoidCallback onLater,
  }) {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => UpdateDialog(
        title: title,
        message: message,
        onUpdate: onUpdate,
        onLater: onLater,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final s = S.of(context);
    return AlertDialog(
      backgroundColor: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      title: Text(
        title,
        style: context.text.titleLarge?.copyWith(color: colors.text),
      ),
      content: Text(
        message,
        style: context.text.bodyMedium?.copyWith(color: colors.muted),
      ),
      actions: [
        TextButton(
          onPressed: onLater,
          child: Text(
            s.updateLater,
            style: context.text.labelLarge?.copyWith(color: colors.muted),
          ),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.accent,
            foregroundColor: colors.accentFg,
          ),
          onPressed: onUpdate,
          child: Text(s.updateNow),
        ),
      ],
    );
  }
}
