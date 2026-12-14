import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sahih_azkar/core/theme/app_spacing.dart';
import 'package:sahih_azkar/core/theme/reading_scale.dart';
import 'package:sahih_azkar/core/ui/app_bottom_sheet.dart';
import 'package:sahih_azkar/core/ui/app_segmented_tabs.dart';
import 'package:sahih_azkar/core/ui/app_soft_card.dart';
import 'package:sahih_azkar/core/ui/reading_text.dart';
import 'package:sahih_azkar/core/ui/section_header.dart';
import 'package:sahih_azkar/core/utils/notification_helper.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Setting.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'widgets/settings_reminder_tile.dart';
import 'widgets/settings_toggle_tile.dart';

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key});

  static Future<void> show(BuildContext context) {
    return AppBottomSheet.show<void>(
      context: context,
      title: S.of(context).settingsTitle,
      child: const SettingsSheet(),
    );
  }

  void _update(BuildContext context, Setting updated) {
    context.read<SettingBloc>().add(UpdateSettingEvent(setting: updated));
  }

  Future<void> _toggleReminder({
    required BuildContext context,
    required Setting setting,
    required int id,
    required String title,
    required TimeOfDay time,
    required bool enabled,
    required Setting Function(Setting s, bool e, TimeOfDay t) apply,
  }) async {
    final updated = apply(setting, enabled, time);
    _update(context, updated);
    try {
      if (enabled) {
        final now = DateTime.now();
        await NotificationHelper.scheduledDailyNotification(
          id: id,
          title: S.of(context).appTitle,
          body: title,
          selectedTime: DateTime(now.year, now.month, now.day, time.hour, time.minute),
        );
      } else {
        await NotificationHelper.cancelNotification(id);
      }
    } catch (_) {}
  }

  Future<void> _pickReminderTime({
    required BuildContext context,
    required Setting setting,
    required int id,
    required String title,
    required TimeOfDay initial,
    required bool enabled,
    required Setting Function(Setting s, bool e, TimeOfDay t) apply,
  }) async {
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null || !context.mounted) return;
    await _toggleReminder(
      context: context,
      setting: setting,
      id: id,
      title: title,
      time: picked,
      enabled: enabled,
      apply: apply,
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return BlocBuilder<SettingBloc, SettingState>(
      builder: (context, state) {
        final setting =
            state is LoadedSettingState ? state.setting : Setting.defaults();

        return ListView(
          shrinkWrap: true,
          padding: const EdgeInsetsDirectional.all(AppSpacing.lg),
          children: [
            SectionHeader(title: s.settingsReadingScale),
            const SizedBox(height: AppSpacing.sm),
            AppSegmentedTabs<ReadingScale>(
              items: const [ReadingScale.sm, ReadingScale.md, ReadingScale.lg],
              selected: setting.readingScale,
              labelBuilder: (scale) => switch (scale) {
                ReadingScale.sm => s.settingsScaleSmall,
                ReadingScale.md => s.settingsScaleMedium,
                ReadingScale.lg => s.settingsScaleLarge,
              },
              onChanged: (scale) =>
                  _update(context, setting.copyWith(readingScale: scale)),
            ),
            const SizedBox(height: AppSpacing.sm),
            AppSoftCard(
              padding: const EdgeInsetsDirectional.all(AppSpacing.md),
              child: ReadingText(
                text: s.settingsPreviewText,
                scale: setting.readingScale,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: s.settingsThemeTitle),
            const SizedBox(height: AppSpacing.sm),
            AppSegmentedTabs<ThemeMode>(
              items: const [ThemeMode.system, ThemeMode.light, ThemeMode.dark],
              selected: setting.themeMode,
              labelBuilder: (mode) => switch (mode) {
                ThemeMode.system => s.settingsThemeSystem,
                ThemeMode.light => s.settingsThemeLight,
                ThemeMode.dark => s.settingsThemeDark,
              },
              onChanged: (mode) =>
                  _update(context, setting.copyWith(themeMode: mode)),
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: s.settingsCounterSection),
            SettingsToggleTile(
              title: s.settingsSound,
              value: setting.noisy,
              onChanged: (v) => _update(context, setting.copyWith(noisy: v)),
            ),
            SettingsToggleTile(
              title: s.settingsVibration,
              value: setting.vibrate,
              onChanged: (v) => _update(context, setting.copyWith(vibrate: v)),
            ),
            SettingsToggleTile(
              title: s.settingsAutoAdvance,
              value: setting.transfer,
              onChanged: (v) => _update(context, setting.copyWith(transfer: v)),
            ),
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: s.settingsRemindersSection),
            SettingsReminderTile(
              title: s.settingsReminderWakeUp,
              time: setting.walkUp,
              enabled: setting.isWalkUp,
              onToggle: (v) => _toggleReminder(
                context: context,
                setting: setting,
                id: 1,
                title: s.settingsReminderWakeUp,
                time: setting.walkUp,
                enabled: v,
                apply: (st, e, t) => st.copyWith(isWalkUp: e, walkUp: t),
              ),
              onPickTime: () => _pickReminderTime(
                context: context,
                setting: setting,
                id: 1,
                title: s.settingsReminderWakeUp,
                initial: setting.walkUp,
                enabled: setting.isWalkUp,
                apply: (st, e, t) => st.copyWith(isWalkUp: e, walkUp: t),
              ),
            ),
            SettingsReminderTile(
              title: s.settingsReminderMorning,
              time: setting.morning,
              enabled: setting.isMorning,
              onToggle: (v) => _toggleReminder(
                context: context,
                setting: setting,
                id: 2,
                title: s.settingsReminderMorning,
                time: setting.morning,
                enabled: v,
                apply: (st, e, t) => st.copyWith(isMorning: e, morning: t),
              ),
              onPickTime: () => _pickReminderTime(
                context: context,
                setting: setting,
                id: 2,
                title: s.settingsReminderMorning,
                initial: setting.morning,
                enabled: setting.isMorning,
                apply: (st, e, t) => st.copyWith(isMorning: e, morning: t),
              ),
            ),
            SettingsReminderTile(
              title: s.settingsReminderEvening,
              time: setting.evening,
              enabled: setting.isEvening,
              onToggle: (v) => _toggleReminder(
                context: context,
                setting: setting,
                id: 3,
                title: s.settingsReminderEvening,
                time: setting.evening,
                enabled: v,
                apply: (st, e, t) => st.copyWith(isEvening: e, evening: t),
              ),
              onPickTime: () => _pickReminderTime(
                context: context,
                setting: setting,
                id: 3,
                title: s.settingsReminderEvening,
                initial: setting.evening,
                enabled: setting.isEvening,
                apply: (st, e, t) => st.copyWith(isEvening: e, evening: t),
              ),
            ),
            SettingsReminderTile(
              title: s.settingsReminderSleep,
              time: setting.sleep,
              enabled: setting.isSleep,
              onToggle: (v) => _toggleReminder(
                context: context,
                setting: setting,
                id: 4,
                title: s.settingsReminderSleep,
                time: setting.sleep,
                enabled: v,
                apply: (st, e, t) => st.copyWith(isSleep: e, sleep: t),
              ),
              onPickTime: () => _pickReminderTime(
                context: context,
                setting: setting,
                id: 4,
                title: s.settingsReminderSleep,
                initial: setting.sleep,
                enabled: setting.isSleep,
                apply: (st, e, t) => st.copyWith(isSleep: e, sleep: t),
              ),
            ),
          ],
        );
      },
    );
  }
}
