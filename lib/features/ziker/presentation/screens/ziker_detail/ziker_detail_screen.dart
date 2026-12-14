import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';

import 'package:sahih_azkar/core/theme/context_ext.dart';
import 'package:sahih_azkar/core/ui/app_bottom_sheet.dart';
import 'package:sahih_azkar/core/utils/Utils.dart';
import 'package:sahih_azkar/core/utils/counter_feedback_helper.dart';
import 'package:sahih_azkar/generated/l10n.dart';
import 'package:sahih_azkar/features/quran/presentation/widgets/quran_reader_sheet.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Setting.dart';
import 'package:sahih_azkar/features/ziker/domain/entities/Ziker.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/azkar/setting/SettingBloc.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_cubit.dart';
import 'package:sahih_azkar/features/ziker/presentation/bloc/progress/ziker_progress_state.dart';
import 'widgets/footnote_sheet_content.dart';
import 'ziker_detail_content_widget.dart';

class ZikerDetailScreen extends StatefulWidget {
  const ZikerDetailScreen({
    super.key,
    required this.ziker,
    required this.categoryType,
    this.initialPage = 0,
  });

  final Ziker ziker;
  final int categoryType;
  final int initialPage;

  @override
  State<ZikerDetailScreen> createState() => _ZikerDetailScreenState();
}

class _ZikerDetailScreenState extends State<ZikerDetailScreen> {
  late final PageController _pageController;
  late final CounterFeedbackHelper _feedback;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    final maxPage = (widget.ziker.arr.length - 1).clamp(0, 9999);
    _currentPage = widget.initialPage.clamp(0, maxPage);
    _pageController = PageController(initialPage: _currentPage);
    _feedback = CounterFeedbackHelper();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _feedback.dispose();
    super.dispose();
  }

  Setting _currentSetting() {
    final state = context.read<SettingBloc>().state;
    return state is LoadedSettingState ? state.setting : Setting.defaults();
  }

  Future<void> _handleCount() async {
    if (!widget.ziker.hasCounter || widget.ziker.arr.isEmpty) return;
    final hadith = widget.ziker.arr[_currentPage];
    final setting = _currentSetting();
    final justCompleted = await context.read<ZikerProgressCubit>().increment(
          zikerId: widget.ziker.id,
          hadithIndex: _currentPage,
          repeatTarget: hadith.no_repeat,
        );

    await _feedback.onStep(setting, completed: justCompleted);

    if (justCompleted &&
        setting.transfer &&
        mounted &&
        _currentPage + 1 < widget.ziker.arr.length) {
      await Future<void>.delayed(const Duration(milliseconds: 400));
      if (!mounted) return;
      _pageController.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    }
  }

  void _handleShare() {
    if (widget.ziker.arr.isEmpty) return;
    final hadith = widget.ziker.arr[_currentPage];
    final text = '${hadith.matn.removeNumberInParentheses().trim()}\n\n${hadith.isnad.trim()}';
    Share.share(text.trim());
  }

  Future<void> _handleCopy() async {
    if (widget.ziker.arr.isEmpty) return;
    final hadith = widget.ziker.arr[_currentPage];
    await Clipboard.setData(
      ClipboardData(text: hadith.matn.removeNumberInParentheses().trim()),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).copiedMessage)),
    );
  }

  void _openFootnote(String number) {
    if (widget.ziker.arr.isEmpty) return;
    final hadith = widget.ziker.arr[_currentPage];
    final text = hadith.isnad.trim().isNotEmpty
        ? hadith.isnad
        : S.of(context).emptyGeneric;
    AppBottomSheet.show<void>(
      context: context,
      title: S.of(context).footnoteTitle(number.replaceArabicNumbers()),
      child: FootnoteSheetContent(isnad: text),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: BlocBuilder<ZikerProgressCubit, ZikerProgressState>(
          builder: (context, progressState) {
            return ZikerDetailContentWidget(
              ziker: widget.ziker,
              pageController: _pageController,
              currentPage: _currentPage,
              progressState: progressState,
              onPageChanged: (index) => setState(() => _currentPage = index),
              onCountTap: _handleCount,
              onResetTap: () =>
                  context.read<ZikerProgressCubit>().resetZiker(widget.ziker.id),
              onShareTap: _handleShare,
              onCopyTap: _handleCopy,
              onFootnoteTap: _openFootnote,
              onOpenQuran: (refs) => QuranReaderSheet.show(context, refs),
            );
          },
        ),
      ),
    );
  }
}
