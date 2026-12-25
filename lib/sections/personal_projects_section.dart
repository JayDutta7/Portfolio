import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/utils/launch_helper.dart';
import '../domain/models/profile_models.dart';
import '../theme/app_theme.dart';
import '../widgets/hover_bento_card.dart';

/// Personal R&D Projects section for the Dark Bento portfolio layout.
///
/// Renders GenAI, on-device ML, and self-built Flutter/Android projects from
/// [Profile.projects] where [Project.category] is [ProjectCategory.personal].
class PersonalProjectsSection extends StatelessWidget {
  final List<Project> projects;
  final GlobalKey? sectionKey;

  const PersonalProjectsSection({
    required this.projects,
    this.sectionKey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final personal = projects
        .where((p) => p.category == ProjectCategory.personal)
        .toList();

    if (personal.isEmpty) return const SizedBox.shrink();

    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 600;

    return Container(
      key: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFA855F7).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFFA855F7).withValues(alpha: 0.35),
              ),
            ),
            child: Text(
              'PERSONAL R&D PROJECTS',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: const Color(0xFFC084FC),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'GenAI, On-Device ML & Self-Built Labs',
            style: GoogleFonts.plusJakartaSans(
              fontSize: isMobile ? 26 : 36,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
              height: 1.12,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Text(
              'Independent R&D projects exploring LLM-powered workflows (Gemini API), '
              'voice/camera mock interviews, multi-tier OCR, and responsive Flutter Web engineering.',
              style: GoogleFonts.inter(
                fontSize: 15,
                height: 1.6,
                color: AppColors.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 1040) {
                const spacing = 20.0;
                final rows = <Widget>[];
                for (int i = 0; i < personal.length; i += 2) {
                  final hasSecond = i + 1 < personal.length;
                  rows.add(
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: _PersonalBentoCard(
                              project: personal[i],
                              index: i,
                              equalHeight: true,
                            ),
                          ),
                          const SizedBox(width: spacing),
                          Expanded(
                            child: hasSecond
                                ? _PersonalBentoCard(
                                    project: personal[i + 1],
                                    index: i + 1,
                                    equalHeight: true,
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ),
                  );
                  if (i + 2 < personal.length) {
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
                  for (int i = 0; i < personal.length; i++) ...[
                    _PersonalBentoCard(
                      project: personal[i],
                      index: i,
                      equalHeight: false,
                    ),
                    if (i < personal.length - 1) const SizedBox(height: 20),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PersonalBentoCard extends StatelessWidget {
  final Project project;
  final int index;
  final bool equalHeight;

  const _PersonalBentoCard({
    required this.project,
    required this.index,
    this.equalHeight = false,
  });

  Color get _accentColor {
    final lower = project.title.toLowerCase();
    if (lower.contains('interview')) return const Color(0xFFA855F7);
    if (lower.contains('odometer')) return AppColors.amber;
    if (lower.contains('scanner') || lower.contains('doc')) return AppColors.emerald;
    return AppColors.electricCyan;
  }

  IconData get _icon {
    final lower = project.title.toLowerCase();
    if (lower.contains('interview')) return Icons.psychology_rounded;
    if (lower.contains('odometer')) return Icons.speed_rounded;
    if (lower.contains('scanner') || lower.contains('doc')) {
      return Icons.document_scanner_rounded;
    }
    return Icons.web_rounded;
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
    final accent = _accentColor;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 600;

    return HoverBentoCard(
      accentGlowColor: accent,
      padding: EdgeInsets.all(isMobile ? 20 : 26),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: accent.withValues(alpha: 0.35)),
                ),
                child: Icon(_icon, size: 20, color: accent),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: accent.withValues(alpha: 0.3)),
                    ),
                    child: Text(
                      project.period.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w800,
                        color: accent,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            project.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            project.company,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: accent,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            project.overview,
            style: GoogleFonts.inter(
              fontSize: 13.5,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
          if (project.keyFeatures.isNotEmpty) ...[
            const SizedBox(height: 16),
            for (final feature in project.keyFeatures.take(4))
              Padding(
                padding: const EdgeInsets.only(bottom: 7),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Container(
                        width: 4.5,
                        height: 4.5,
                        decoration: BoxDecoration(
                          color: accent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        feature,
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          height: 1.45,
                          color: AppColors.textPrimary.withValues(alpha: 0.85),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
          const SizedBox(height: 16),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final tech in project.techStack)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.cardSurfaceElevated,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppColors.cardBorder),
                  ),
                  child: Text(
                    tech,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
            ],
          ),
          if (project.links.isNotEmpty) ...[
            if (equalHeight) const Spacer(),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 8,
              children: [
                for (final link in project.links)
                  MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      onTap: () => LaunchHelper.openUrl(link.url),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: accent.withValues(alpha: 0.35)),
                        ),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(_linkIcon(link.type), size: 13, color: accent),
                              const SizedBox(width: 6),
                              Text(
                                link.label,
                                style: GoogleFonts.jetBrainsMono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.textPrimary,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(Icons.arrow_outward_rounded, size: 11, color: accent),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
