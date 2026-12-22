import 'package:flutter/material.dart';

import 'tokens.dart';

class CompactSearchField extends StatelessWidget {
  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;
  const CompactSearchField({
    super.key,
    this.controller,
    required this.hint,
    required this.onChanged,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    textInputAction: TextInputAction.search,
    style: const TextStyle(
      fontSize: AppMetrics.searchFontSize,
      height: AppMetrics.searchLineHeight,
      color: AppColors.ink,
    ),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: AppMetrics.searchFontSize,
        color: AppColors.inkSoft,
      ),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppMetrics.searchPaddingX,
        vertical: AppMetrics.searchPaddingY,
      ),
      prefixIcon: const Icon(
        Icons.search_rounded,
        size: AppMetrics.searchIconSize,
      ),
      prefixIconConstraints: const BoxConstraints(
        minWidth: 38,
        minHeight: AppMetrics.searchHeight,
      ),
      suffixIconConstraints: const BoxConstraints(
        minWidth: 40,
        minHeight: AppMetrics.searchHeight,
      ),
      suffixIcon: onClear == null
          ? null
          : IconButton(
              tooltip: '清空搜索',
              icon: const Icon(Icons.close_rounded, size: 17),
              onPressed: onClear,
            ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppMetrics.searchRadius),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppMetrics.searchRadius),
        borderSide: const BorderSide(color: AppColors.line),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppMetrics.searchRadius),
        borderSide: const BorderSide(color: AppColors.cobalt),
      ),
    ),
  );
}

class SurfaceCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsetsGeometry padding;
  const SurfaceCard({
    super.key,
    required this.child,
    this.color = AppColors.surface,
    this.padding = const EdgeInsets.all(AppMetrics.cardPadding),
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(AppMetrics.cardRadius),
      border: Border.all(
        color: AppColors.line.withValues(alpha: AppMetrics.cardBorderOpacity),
      ),
      boxShadow: color == AppColors.surface
          ? [
              BoxShadow(
                color: AppColors.ink.withValues(
                  alpha: AppMetrics.cardShadowOpacity,
                ),
                blurRadius: AppMetrics.cardShadowBlur,
                offset: const Offset(0, AppMetrics.cardShadowY),
              ),
            ]
          : [],
    ),
    child: child,
  );
}

class SectionTitle extends StatelessWidget {
  final String eyebrow, title;
  final Widget? trailing;
  const SectionTitle({
    super.key,
    required this.eyebrow,
    required this.title,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(
      top: AppMetrics.sectionTop,
      bottom: AppMetrics.sectionBottom,
    ),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                eyebrow,
                style: const TextStyle(
                  fontSize: AppMetrics.eyebrowFontSize,
                  letterSpacing: AppMetrics.eyebrowSpacing,
                  color: AppColors.inkSoft,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: AppMetrics.sectionGap),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool busy;
  final IconData? icon;
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.busy = false,
    this.icon,
  });
  @override
  Widget build(BuildContext context) => FilledButton(
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.cobalt,
      foregroundColor: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: label.isEmpty ? 0 : AppMetrics.buttonPaddingX,
      ),
      minimumSize: const Size(0, AppMetrics.buttonHeight),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppMetrics.buttonRadius),
      ),
    ),
    onPressed: busy ? null : onPressed,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (busy)
          const SizedBox(
            width: AppMetrics.buttonIconSize,
            height: AppMetrics.buttonIconSize,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else if (icon != null)
          Icon(icon, size: AppMetrics.buttonIconSize),
        if (label.isNotEmpty && (busy || icon != null))
          const SizedBox(width: AppMetrics.buttonGap),
        if (label.isNotEmpty)
          Flexible(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
      ],
    ),
  );
}

class ErrorNotice extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  const ErrorNotice({super.key, required this.message, this.onRetry});
  @override
  Widget build(BuildContext context) => SurfaceCard(
    color: AppColors.coralSoft,
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(message, style: const TextStyle(color: AppColors.danger)),
        if (onRetry != null)
          TextButton(onPressed: onRetry, child: const Text('重新加载')),
      ],
    ),
  );
}

class TagChip extends StatelessWidget {
  final String label;
  final Color background, foreground;
  const TagChip(
    this.label, {
    super.key,
    this.background = AppColors.canvas,
    this.foreground = AppColors.inkSoft,
  });
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: AppMetrics.tagPaddingX,
      vertical: AppMetrics.tagPaddingY,
    ),
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(AppMetrics.tagRadius),
    ),
    child: Text(
      label,
      style: TextStyle(
        fontSize: AppMetrics.tagFontSize,
        color: foreground,
        fontWeight: FontWeight.w600,
      ),
    ),
  );
}
