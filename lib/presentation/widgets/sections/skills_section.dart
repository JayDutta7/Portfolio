import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/models/profile_models.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';
import '../common/section_wrapper.dart';

class SkillsSection extends StatelessWidget {
  final Profile profile;
  final GlobalKey? sectionKey;
  const SkillsSection({required this.profile, this.sectionKey, super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SectionWrapper(
      sectionKey: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: Text(
                  'TOOLKIT',
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          GradientText(
            'High-end engineering\ncapabilities.',
            colors: isDark
                ? [Colors.white, AppColors.accent, AppColors.secondary]
                : [AppColors.lightTextPrimary, AppColors.primary],
            style: theme.textTheme.displayMedium?.copyWith(
              height: 1.05,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 64),
          _ModernToolkitPalette(categories: profile.skillCategories),
        ],
      ),
    );
  }
}

class _ModernToolkitPalette extends StatelessWidget {
  final List<SkillCategory> categories;

  const _ModernToolkitPalette({required this.categories});

  static Color _colorFor(String iconAsset, int index, {required bool isDark}) {
    switch (iconAsset) {
      case 'ai':
        return isDark ? const Color(0xFFC084FC) : const Color(0xFF7E22CE);
      case 'mobile':
        return isDark ? AppColors.primary : const Color(0xFF4F46E5);
      case 'state':
        return isDark ? AppColors.accent : const Color(0xFF7C3AED);
      case 'architecture':
        return isDark ? AppColors.secondary : const Color(0xFF0E7490);
      case 'storage':
        return isDark ? AppColors.emerald : const Color(0xFF047857);
      case 'networking':
        return isDark ? AppColors.amber : const Color(0xFFB45309);
      case 'tools':
        return isDark ? const Color(0xFFF472B6) : const Color(0xFFBE185D);
      default:
        const palette = [
          AppColors.primary,
          AppColors.secondary,
          AppColors.accent,
          AppColors.emerald,
          AppColors.amber,
          Color(0xFFEC4899),
        ];
        return palette[index % palette.length];
    }
  }

  static IconData _iconFor(String iconAsset) {
    switch (iconAsset) {
      case 'ai':
        return Icons.auto_awesome_rounded;
      case 'mobile':
        return Icons.smartphone_rounded;
      case 'state':
        return Icons.sync_rounded;
      case 'architecture':
        return Icons.account_tree_rounded;
      case 'storage':
        return Icons.storage_rounded;
      case 'networking':
        return Icons.sensors_rounded;
      case 'tools':
        return Icons.build_circle_outlined;
      default:
        return Icons.cloud_done_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final featuredCategories =
        categories.where((c) => c.iconAsset == 'ai').toList();
    final gridCategories =
        categories.where((c) => c.iconAsset != 'ai').toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final int columns;
        if (width >= 1180) {
          columns = 3;
        } else if (width >= 680) {
          columns = 2;
        } else {
          columns = 1;
        }

        const spacing = 18.0;
        final rows = <Widget>[];

        for (final featured in featuredCategories) {
          rows.add(
            _ToolkitCardRich(
              title: featured.title.toUpperCase(),
              items: featured.skills,
              color: _colorFor(featured.iconAsset, 0, isDark: isDark),
              icon: _iconFor(featured.iconAsset),
            ),
          );
          rows.add(const SizedBox(height: spacing));
        }

        for (int i = 0; i < gridCategories.length; i += columns) {
          final end = (i + columns < gridCategories.length)
              ? i + columns
              : gridCategories.length;
          final rowChildren = <Widget>[];
          for (int j = i; j < i + columns; j++) {
            if (j < end) {
              final cat = gridCategories[j];
              rowChildren.add(
                Expanded(
                  child: _ToolkitCardRich(
                    title: cat.title.toUpperCase(),
                    items: cat.skills,
                    color: _colorFor(cat.iconAsset, j, isDark: isDark),
                    icon: _iconFor(cat.iconAsset),
                  ),
                ),
              );
            } else {
              rowChildren.add(const Expanded(child: SizedBox.shrink()));
            }
            if (j < i + columns - 1) {
              rowChildren.add(const SizedBox(width: spacing));
            }
          }

          rows.add(
            columns == 1
                ? (rowChildren.first is Expanded
                    ? (rowChildren.first as Expanded).child
                    : rowChildren.first)
                : IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: rowChildren,
                    ),
                  ),
          );
          if (end < gridCategories.length) {
            rows.add(const SizedBox(height: spacing));
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}

class _ToolkitCardRich extends StatelessWidget {
  final String title;
  final List<String> items;
  final Color color;
  final IconData icon;

  const _ToolkitCardRich({
    required this.title,
    required this.items,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 640;

    return GlassContainer(
      padding: EdgeInsets.all(isMobile ? 18 : 22),
      glowColor: color,
      borderColor: color.withValues(alpha: isDark ? 0.3 : 0.25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 38),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: isDark ? 0.15 : 0.1),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: color.withValues(alpha: isDark ? 0.3 : 0.25),
                    ),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: color,
                      letterSpacing: 1.0,
                      fontSize: 11,
                      height: 1.25,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in items)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isDark
                        ? theme.colorScheme.surface
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.dividerColor.withValues(alpha: isDark ? 0.9 : 0.8),
                    ),
                  ),
                  child: Text(
                    item,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 11.8,
                      height: 1.2,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
