import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/launch_helper.dart';
import '../../../domain/models/profile_models.dart';
import '../../pages/project_details_page.dart';
import '../common/glass_container.dart';
import '../common/gradient_text.dart';
import '../common/section_wrapper.dart';

class PersonalProjectsSection extends StatelessWidget {
  final Profile profile;
  final GlobalKey? sectionKey;

  const PersonalProjectsSection({
    required this.profile,
    this.sectionKey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final personalProjects = profile.projects
        .where((p) => p.category == ProjectCategory.personal)
        .toList();

    if (personalProjects.isEmpty) {
      return const SizedBox.shrink();
    }

    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 640;

    return SelectionArea(
      child: SectionWrapper(
        sectionKey: sectionKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.accent.withValues(alpha: 0.35),
                    ),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'PERSONAL R&D PROJECTS',
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: isDark ? const Color(0xFFC084FC) : AppColors.accent,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            GradientText(
              'GenAI, vision & self-built\nengineering labs.',
              colors: isDark
                  ? [Colors.white, AppColors.accent, AppColors.primary]
                  : [AppColors.lightTextPrimary, AppColors.accent],
              style: theme.textTheme.displayMedium?.copyWith(
                height: 1.05,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: Text(
                'Hands-on R&D applications bridging Flutter and Native Android with Generative AI '
                '(Gemini API), real-time voice/camera workflows, multi-tier OCR, and on-device ML.',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: isMobile ? 14.5 : 16,
                  height: 1.65,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                ),
              ),
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, constraints) {
                final maxW = constraints.maxWidth;
                if (maxW >= 1040) {
                  const spacing = 20.0;
                  final rows = <Widget>[];
                  for (int i = 0; i < personalProjects.length; i += 2) {
                    final hasSecond = i + 1 < personalProjects.length;
                    rows.add(
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _PersonalProjectCard(
                                project: personalProjects[i],
                                index: i,
                                equalHeight: true,
                              ),
                            ),
                            const SizedBox(width: spacing),
                            Expanded(
                              child: hasSecond
                                  ? _PersonalProjectCard(
                                      project: personalProjects[i + 1],
                                      index: i + 1,
                                      equalHeight: true,
                                    )
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                    );
                    if (i + 2 < personalProjects.length) {
                      rows.add(const SizedBox(height: spacing));
                    }
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: rows,
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (int i = 0; i < personalProjects.length; i++) ...[
                      _PersonalProjectCard(
                        project: personalProjects[i],
                        index: i,
                        equalHeight: false,
                      ),
                      if (i < personalProjects.length - 1)
                        const SizedBox(height: 20),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonalProjectCard extends StatefulWidget {
  final Project project;
  final int index;
  final bool equalHeight;

  const _PersonalProjectCard({
    required this.project,
    required this.index,
    this.equalHeight = false,
  });

  @override
  State<_PersonalProjectCard> createState() => _PersonalProjectCardState();
}

class _PersonalProjectCardState extends State<_PersonalProjectCard> {
  bool _isHovered = false;

  Color _accentFor(Project project) {
    final lower = project.title.toLowerCase();
    if (lower.contains('interview')) return const Color(0xFFA855F7);
    if (lower.contains('odometer')) return AppColors.amber;
    if (lower.contains('scanner') || lower.contains('doc')) return AppColors.emerald;
    if (lower.contains('portfolio')) return AppColors.flutterBlue;
    const palette = [
      Color(0xFFA855F7),
      AppColors.emerald,
      AppColors.amber,
      AppColors.flutterBlue,
    ];
    return palette[widget.index % palette.length];
  }

  IconData _iconFor(Project project) {
    final lower = project.title.toLowerCase();
    if (lower.contains('interview')) return Icons.psychology_rounded;
    if (lower.contains('odometer')) return Icons.speed_rounded;
    if (lower.contains('scanner') || lower.contains('doc')) {
      return Icons.document_scanner_rounded;
    }
    if (lower.contains('portfolio')) return Icons.web_rounded;
    return Icons.science_rounded;
  }

  IconData _linkIcon(ProjectLinkType type) {
    switch (type) {
      case ProjectLinkType.playStore:
        return Icons.shop_outlined;
      case ProjectLinkType.appStore:
        return Icons.apple;
      case ProjectLinkType.web:
        return Icons.language_rounded;
      case ProjectLinkType.github:
        return Icons.code_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 640;
    final accent = _accentFor(widget.project);
    final displayAccent = !isDark && accent == AppColors.emerald
        ? const Color(0xFF047857)
        : (!isDark && accent == AppColors.amber
            ? const Color(0xFFB45309)
            : (!isDark && accent == AppColors.flutterBlue
                ? const Color(0xFF0284C7)
                : (!isDark && accent == const Color(0xFFA855F7)
                    ? const Color(0xFF7E22CE)
                    : accent)));

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GlassContainer(
        padding: EdgeInsets.all(isMobile ? 18 : 26),
        glowColor: accent,
        borderColor: _isHovered
            ? displayAccent.withValues(alpha: 0.6)
            : displayAccent.withValues(alpha: 0.25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Icon + Status Badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: displayAccent.withValues(alpha: isDark ? 0.16 : 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: displayAccent.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Icon(_iconFor(widget.project), size: 22, color: displayAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: displayAccent.withValues(alpha: isDark ? 0.12 : 0.08),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: displayAccent.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        widget.project.period.toUpperCase(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: displayAccent,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Title & Subtitle
            Text(
              widget.project.title,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                letterSpacing: -0.4,
                fontSize: isMobile ? 21 : 23,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.project.company,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: displayAccent,
              ),
            ),
            const SizedBox(height: 14),

            // Overview
            Text(
              widget.project.overview,
              style: theme.textTheme.bodyMedium?.copyWith(
                height: 1.6,
                fontSize: 14,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.84),
              ),
            ),

            // Key Highlights
            if (widget.project.keyFeatures.isNotEmpty) ...[
              const SizedBox(height: 16),
              for (final feature in widget.project.keyFeatures.take(4))
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: displayAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          feature,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontSize: 12.8,
                            height: 1.48,
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.78),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],

            const SizedBox(height: 16),

            // Tech Stack Chips
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tech in widget.project.techStack)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(7),
                      border: Border.all(
                        color: displayAccent.withValues(alpha: isDark ? 0.28 : 0.22),
                      ),
                    ),
                    child: Text(
                      tech,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                      ),
                    ),
                  ),
              ],
            ),

            if (widget.equalHeight) const Spacer(),
            const SizedBox(height: 20),

            // Actions
            Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            ProjectDetailsPage(project: widget.project),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) =>
                                FadeTransition(opacity: animation, child: child),
                      ),
                    );
                  },
                  borderRadius: BorderRadius.circular(100),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(
                      color: displayAccent.withValues(alpha: isDark ? 0.16 : 0.1),
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(
                        color: displayAccent.withValues(alpha: 0.45),
                      ),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'DETAILS',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                              color: displayAccent,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 14,
                            color: displayAccent,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                for (final link in widget.project.links)
                  InkWell(
                    onTap: () => LaunchHelper.openUrl(link.url),
                    borderRadius: BorderRadius.circular(100),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(color: theme.dividerColor),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _linkIcon(link.type),
                              size: 14,
                              color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              link.label,
                              style: GoogleFonts.jetBrainsMono(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w700,
                                color: theme.colorScheme.onSurface.withValues(alpha: 0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
