import 'package:flutter/material.dart';

import 'tokens.dart';

/// One-shot entrance animation; respects the system's Reduce Motion preference.
class Reveal extends StatelessWidget {
  final Widget child;
  const Reveal({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: AppMotion.reveal,
      curve: Curves.easeOutCubic,
      child: child,
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, AppMetrics.revealOffset * (1 - value)),
          child: child,
        ),
      ),
    );
  }
}

class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const Pressable({super.key, required this.child, required this.onTap});
  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool down = false;
  @override
  Widget build(BuildContext context) => GestureDetector(
    onTapDown: (_) => setState(() => down = true),
    onTapUp: (_) => setState(() => down = false),
    onTapCancel: () => setState(() => down = false),
    onTap: widget.onTap,
    child: AnimatedScale(
      scale: down ? AppMetrics.pressScale : 1,
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : AppMotion.press,
      child: widget.child,
    ),
  );
}
