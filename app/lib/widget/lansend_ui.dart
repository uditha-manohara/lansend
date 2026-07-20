import 'package:flutter/material.dart';
import 'package:lansend_app/config/theme.dart';

/// The app background is deliberately quiet. Motion is reserved for useful
/// feedback such as discovery and transfer progress.
class LANSendBackdrop extends StatelessWidget {
  final Widget child;

  const LANSendBackdrop({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return ColoredBox(color: Theme.of(context).scaffoldBackgroundColor, child: child);
  }
}

/// A plain LANSend surface used where content needs visual grouping.
class LANSendPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;
  final bool emphasized;

  const LANSendPanel({
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius,
    this.emphasized = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: emphasized ? theme.colorScheme.primary.withValues(alpha: dark ? 0.07 : 0.045) : (dark ? LANSendColors.card : LANSendColors.lightCard),
        borderRadius: borderRadius ?? BorderRadius.circular(LANSendRadii.card),
        border: Border.all(
          color: emphasized ? theme.colorScheme.primary.withValues(alpha: 0.34) : theme.colorScheme.outline.withValues(alpha: 0.78),
        ),
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}

class LANSendStatusChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const LANSendStatusChip({required this.icon, required this.label, this.color, super.key});

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: effectiveColor.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: effectiveColor),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: effectiveColor, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class LANSendSectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const LANSendSectionTitle({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, size: 22, color: scheme.primary),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: Theme.of(context).textTheme.bodySmall),
              ],
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}
