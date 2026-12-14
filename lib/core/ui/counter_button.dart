import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/context_ext.dart';
import '../utils/Utils.dart';

class CounterButton extends StatefulWidget {
  const CounterButton({
    super.key,
    required this.current,
    required this.target,
    required this.onTap,
    this.size = 112,
    this.semanticsLabel,
  });

  final int current;
  final int target;
  final VoidCallback onTap;
  final double size;
  final String? semanticsLabel;

  @override
  State<CounterButton> createState() => _CounterButtonState();
}

class _CounterButtonState extends State<CounterButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.95), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.95, end: 1.03), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.03, end: 1.0), weight: 30),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (!MediaQuery.disableAnimationsOf(context)) {
      _controller.forward(from: 0);
    }
    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isOpen = widget.target <= 0;
    final isDone = !isOpen && widget.current >= widget.target;
    final progress = isOpen ? 0.0 : (widget.current / widget.target).clamp(0.0, 1.0);
    final ringColor = isDone ? colors.gold : colors.accent;

    return Semantics(
      button: true,
      label: widget.semanticsLabel ?? S.of(context).tapToCount,
      value: isOpen
          ? widget.current.toString()
          : '${widget.current}/${widget.target}',
      child: ScaleTransition(
        scale: _scale,
        child: Material(
          color: isDone ? colors.goldSoft : colors.surface,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: _handleTap,
            customBorder: const CircleBorder(),
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: widget.size - 8,
                    height: widget.size - 8,
                    child: CircularProgressIndicator(
                      value: isOpen ? 1.0 : progress,
                      strokeWidth: 5,
                      backgroundColor: colors.border,
                      valueColor: AlwaysStoppedAnimation<Color>(ringColor),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isDone)
                        Icon(Icons.check_rounded, size: 32, color: colors.gold)
                      else
                        Text(
                          widget.current.toString().replaceArabicNumbers(),
                          style: AppTheme.getTextStyle(
                            fontSize: widget.size * 0.28,
                            fontWeight: FontWeight.w700,
                            color: colors.text,
                          ),
                        ),
                      if (!isOpen)
                        Text(
                          '/ ${widget.target}'.replaceArabicNumbers(),
                          style: context.text.titleSmall?.copyWith(
                            color: isDone ? colors.gold : colors.muted,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
