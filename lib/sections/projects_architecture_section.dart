import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/utils/launch_helper.dart';
import '../domain/models/profile_models.dart';
import '../theme/app_theme.dart';
import '../widgets/hover_bento_card.dart';

/// Interactive "Product vs. Architecture" Case Study Cards
///
/// Features:
/// - Stateful `ProjectBentoCard` with `[ Overview ]` | `[ Architecture ]` segmented toggle
/// - AnimatedCrossFade / AnimatedSwitcher transitions
/// - Overview Mode: Problem solved, quantifiable business impact, tech chips, screenshots
/// - Architecture Mode: JetBrains Mono visual blueprint with:
///   Presentation Layer -> Domain / UseCases -> Data / Offline Sync -> Platform Bridge / Native Services
/// - Strictly populated with the 5 verified enterprise & commercial production applications
class ProjectsArchitectureSection extends StatelessWidget {
  final GlobalKey? sectionKey;

  const ProjectsArchitectureSection({this.sectionKey, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: sectionKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          const _SectionHeaderBlueprint(
            badge: 'ENTERPRISE PRODUCTION CASE STUDIES',
            title: 'Commercial Systems & Architecture Blueprints',
            subtitle:
                'Explore the real-world production applications I have architected and scaled. '
                'Toggle between the business problem/impact overview and the JetBrains Mono technical blueprint.',
          ),
          const SizedBox(height: 36),

          // 5 Verified Enterprise Case Studies
          for (int i = 0; i < _enterpriseCaseStudies.length; i++) ...[
            ProjectBentoCard(
              caseStudy: _enterpriseCaseStudies[i],
              index: i + 1,
            ),
            if (i < _enterpriseCaseStudies.length - 1)
              const SizedBox(height: 32),
          ],
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Section Header
// ---------------------------------------------------------------------------
class _SectionHeaderBlueprint extends StatelessWidget {
  final String badge;
  final String title;
  final String subtitle;

  const _SectionHeaderBlueprint({
    required this.badge,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.electricCyan.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: AppColors.electricCyan.withValues(alpha: 0.3),
            ),
          ),
          child: Text(
            badge,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: AppColors.electricCyan,
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Title
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: isMobile ? 26 : 38,
            fontWeight: FontWeight.w800,
            letterSpacing: -1.2,
            height: 1.12,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),

        // Subtitle
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Text(
            subtitle,
            style: GoogleFonts.inter(
              fontSize: 15,
              height: 1.6,
              color: AppColors.textSecondary,
            ),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Stateful Project Bento Card with Segmented Toggle
// ---------------------------------------------------------------------------
class ProjectBentoCard extends StatefulWidget {
  final EnterpriseCaseStudy caseStudy;
  final int index;

  const ProjectBentoCard({
    required this.caseStudy,
    required this.index,
    super.key,
  });

  @override
  State<ProjectBentoCard> createState() => _ProjectBentoCardState();
}

class _ProjectBentoCardState extends State<ProjectBentoCard> {
  bool _isArchitectureMode = false;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 720;
    final accentColor = widget.caseStudy.accentColor;

    return HoverBentoCard(
      accentGlowColor: accentColor,
      padding: EdgeInsets.all(isMobile ? 20 : 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row: Badges & Segmented Toggle
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              // Metadata badges
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                        color: accentColor.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Text(
                      'CASE STUDY 0${widget.index}',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: accentColor,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.cardSurfaceElevated,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Text(
                      widget.caseStudy.company.toUpperCase(),
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textSecondary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  Text(
                    widget.caseStudy.platformSummary,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),

              // Segmented Toggle: [ Overview ] | [ Architecture ]
              _SegmentedModeToggle(
                isArchitecture: _isArchitectureMode,
                accentColor: accentColor,
                onChanged: (isArch) {
                  setState(() => _isArchitectureMode = isArch);
                },
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Project Title
          Text(
            widget.caseStudy.title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: isMobile ? 22 : 28,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.caseStudy.roleAndPeriod,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: accentColor,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 24),

          // Animated CrossFade between Overview & Architecture
          AnimatedCrossFade(
            duration: const Duration(milliseconds: 320),
            firstCurve: Curves.easeInOutCubic,
            secondCurve: Curves.easeInOutCubic,
            crossFadeState: _isArchitectureMode
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstChild: _OverviewView(
              caseStudy: widget.caseStudy,
              accentColor: accentColor,
              isMobile: isMobile,
            ),
            secondChild: _ArchitectureView(
              caseStudy: widget.caseStudy,
              accentColor: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Segmented Toggle Widget
// ---------------------------------------------------------------------------
class _SegmentedModeToggle extends StatelessWidget {
  final bool isArchitecture;
  final Color accentColor;
  final ValueChanged<bool> onChanged;

  const _SegmentedModeToggle({
    required this.isArchitecture,
    required this.accentColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.canvasBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.cardBorder, width: 1),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _TogglePill(
              label: 'Overview',
              icon: Icons.article_outlined,
              isSelected: !isArchitecture,
              accentColor: accentColor,
              onTap: () => onChanged(false),
            ),
            _TogglePill(
              label: 'Architecture',
              icon: Icons.account_tree_outlined,
              isSelected: isArchitecture,
              accentColor: accentColor,
              onTap: () => onChanged(true),
            ),
          ],
        ),
      ),
    );
  }
}

class _TogglePill extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color accentColor;
  final VoidCallback onTap;

  const _TogglePill({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected
              ? accentColor.withValues(alpha: 0.16)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: isSelected
                ? accentColor.withValues(alpha: 0.55)
                : Colors.transparent,
            width: 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: accentColor.withValues(alpha: 0.15),
                    blurRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isSelected ? accentColor : AppColors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.jetBrainsMono(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                color: isSelected ? AppColors.textPrimary : AppColors.textSecondary,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Mode 1: Overview View
// ---------------------------------------------------------------------------
class _OverviewView extends StatelessWidget {
  final EnterpriseCaseStudy caseStudy;
  final Color accentColor;
  final bool isMobile;

  const _OverviewView({
    required this.caseStudy,
    required this.accentColor,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width > 1024;
    final hasScreenshot = caseStudy.screenshotUrl != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isDesktop && hasScreenshot)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 7,
                child: _buildOverviewContent(context),
              ),
              const SizedBox(width: 32),
              Expanded(
                flex: 4,
                child: _buildDeviceMockupPreview(context),
              ),
            ],
          )
        else ...[
          _buildOverviewContent(context),
          if (hasScreenshot) ...[
            const SizedBox(height: 24),
            _buildDeviceMockupPreview(context),
          ],
        ],
      ],
    );
  }

  Widget _buildOverviewContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Problem Statement Box
        _ImpactInfoCard(
          number: '01',
          title: 'PROBLEM SCOPE & CHALLENGE',
          content: caseStudy.problemSolved,
          accentColor: accentColor,
        ),
        const SizedBox(height: 14),

        // Business & Quantifiable Impact Box
        _ImpactInfoCard(
          number: '02',
          title: 'QUANTIFIABLE BUSINESS IMPACT',
          content: caseStudy.businessImpact,
          accentColor: AppColors.emerald,
        ),
        const SizedBox(height: 20),

        // Tech Chips
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'ENGINEERING STACK CHIPS',
              style: GoogleFonts.jetBrainsMono(
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final tech in caseStudy.techChips)
                  _TechChipPill(label: tech, accentColor: accentColor),
              ],
            ),
          ],
        ),

        // Action Links
        if (caseStudy.links.isNotEmpty) ...[
          const SizedBox(height: 22),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              for (final link in caseStudy.links)
                _CaseStudyActionLink(link: link, accentColor: accentColor),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildDeviceMockupPreview(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 240),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: accentColor.withValues(alpha: 0.18),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            caseStudy.screenshotUrl!,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 200,
              color: AppColors.cardSurfaceElevated,
              child: Center(
                child: Icon(
                  Icons.phone_iphone_rounded,
                  size: 48,
                  color: accentColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ImpactInfoCard extends StatelessWidget {
  final String number;
  final String title;
  final String content;
  final Color accentColor;

  const _ImpactInfoCard({
    required this.number,
    required this.title,
    required this.content,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: accentColor.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.22),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                number,
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  color: accentColor,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: accentColor,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: GoogleFonts.inter(
              fontSize: 14,
              height: 1.6,
              color: AppColors.textPrimary.withValues(alpha: 0.92),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechChipPill extends StatelessWidget {
  final String label;
  final Color accentColor;

  const _TechChipPill({required this.label, required this.accentColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.cardSurfaceElevated,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.cardBorder,
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.jetBrainsMono(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}

class _CaseStudyActionLink extends StatelessWidget {
  final ProjectLink link;
  final Color accentColor;

  const _CaseStudyActionLink({
    required this.link,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => LaunchHelper.openUrl(link.url),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: accentColor.withValues(alpha: 0.4),
              width: 1,
            ),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getLinkIcon(link.type),
                  size: 14,
                  color: accentColor,
                ),
                const SizedBox(width: 7),
                Text(
                  link.label,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 12,
                  color: accentColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  IconData _getLinkIcon(ProjectLinkType type) {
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
}

// ---------------------------------------------------------------------------
// Mode 2: Architecture Blueprint View (JetBrains Mono Visual Blueprint)
// ---------------------------------------------------------------------------
class _ArchitectureView extends StatelessWidget {
  final EnterpriseCaseStudy caseStudy;
  final Color accentColor;

  const _ArchitectureView({
    required this.caseStudy,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final bp = caseStudy.blueprint;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF07090E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.35),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Blueprint Terminal Header
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 8,
                children: [
                  Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: AppColors.emerald,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Text(
                    'ARCHITECTURE BLUEPRINT // TIERED CLEAN PATTERN',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: AppColors.electricCyan,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.cardSurfaceElevated,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Text(
                  'STRICT SEPARATION OF CONCERNS',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: AppColors.emerald,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 4-Tier Visual Architecture Blueprint Pipeline
          _BlueprintLayerNode(
            stepNumber: '01',
            layerName: 'PRESENTATION LAYER',
            techTag: bp.presentationLayer,
            details: bp.presentationDetails,
            accentColor: AppColors.electricCyan,
          ),
          const _LayerConnectorArrow(),

          _BlueprintLayerNode(
            stepNumber: '02',
            layerName: 'DOMAIN / USECASES LAYER',
            techTag: bp.domainLayer,
            details: bp.domainDetails,
            accentColor: const Color(0xFFA855F7),
          ),
          const _LayerConnectorArrow(),

          _BlueprintLayerNode(
            stepNumber: '03',
            layerName: 'DATA / OFFLINE SYNC LAYER',
            techTag: bp.dataLayer,
            details: bp.dataDetails,
            accentColor: AppColors.amber,
          ),
          const _LayerConnectorArrow(),

          _BlueprintLayerNode(
            stepNumber: '04',
            layerName: 'PLATFORM BRIDGE / NATIVE SERVICES',
            techTag: bp.platformBridgeLayer,
            details: bp.platformBridgeDetails,
            accentColor: AppColors.emerald,
          ),

          const SizedBox(height: 24),
          const Divider(color: AppColors.cardBorder, height: 1),
          const SizedBox(height: 20),

          // Architectural Specifications Matrix Table
          Text(
            'RUNTIME & PLATFORM CHARACTERISTICS',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              for (final entry in bp.architectureSpecs.entries)
                _SpecMatrixPill(keyLabel: entry.key, value: entry.value),
            ],
          ),
        ],
      ),
    );
  }
}

class _BlueprintLayerNode extends StatelessWidget {
  final String stepNumber;
  final String layerName;
  final String techTag;
  final List<String> details;
  final Color accentColor;

  const _BlueprintLayerNode({
    required this.stepNumber,
    required this.layerName,
    required this.techTag,
    required this.details,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.cardSurfaceSolid,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 6,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      stepNumber,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        color: accentColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    layerName,
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  techTag,
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: accentColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final item in details)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '  ↳ ',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 11,
                      color: accentColor,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      item,
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 11.5,
                        color: AppColors.textSecondary,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LayerConnectorArrow extends StatelessWidget {
  const _LayerConnectorArrow();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 1,
              height: 14,
              color: AppColors.cardBorder,
            ),
            const SizedBox(width: 6),
            const Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16,
              color: AppColors.electricCyan,
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecMatrixPill extends StatelessWidget {
  final String keyLabel;
  final String value;

  const _SpecMatrixPill({
    required this.keyLabel,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardSurfaceSolid,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$keyLabel: ',
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textMuted,
            ),
          ),
          Text(
            value,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// 5 Commercial & Enterprise Production Case Studies Models & Data
// ---------------------------------------------------------------------------
class EnterpriseCaseStudy {
  final String title;
  final String company;
  final String roleAndPeriod;
  final String platformSummary;
  final String problemSolved;
  final String businessImpact;
  final List<String> techChips;
  final String? screenshotUrl;
  final List<ProjectLink> links;
  final Color accentColor;
  final ArchitectureBlueprint blueprint;

  const EnterpriseCaseStudy({
    required this.title,
    required this.company,
    required this.roleAndPeriod,
    required this.platformSummary,
    required this.problemSolved,
    required this.businessImpact,
    required this.techChips,
    required this.screenshotUrl,
    required this.links,
    required this.accentColor,
    required this.blueprint,
  });
}

class ArchitectureBlueprint {
  final String presentationLayer;
  final List<String> presentationDetails;
  final String domainLayer;
  final List<String> domainDetails;
  final String dataLayer;
  final List<String> dataDetails;
  final String platformBridgeLayer;
  final List<String> platformBridgeDetails;
  final Map<String, String> architectureSpecs;

  const ArchitectureBlueprint({
    required this.presentationLayer,
    required this.presentationDetails,
    required this.domainLayer,
    required this.domainDetails,
    required this.dataLayer,
    required this.dataDetails,
    required this.platformBridgeLayer,
    required this.platformBridgeDetails,
    required this.architectureSpecs,
  });
}

final List<EnterpriseCaseStudy> _enterpriseCaseStudies = [
  // 1. Retail CRM (Shyam Steel)
  const EnterpriseCaseStudy(
    title: 'Retail CRM (Field-Force Management)',
    company: 'Shyam Steel Industries Ltd.',
    roleAndPeriod: 'Senior Android Developer · 2021 – 2024',
    platformSummary: 'Native Android · Kotlin · MVVM · Clean Architecture',
    problemSolved:
        'Distributed retail field teams working across low-connectivity territories required an offline-first '
        'Android CRM with local data caching, bidirectional synchronization, dealer check-ins, and GPS workflow automation.',
    businessImpact:
        'Enabled dependable offline-first field operations with automated dealer check-ins, bidirectional Room-to-server '
        'sync, and GPS workflow automation across diverse Android devices.',
    techChips: [
      'Kotlin',
      'Android SDK',
      'MVVM',
      'Clean Architecture',
      'Room DB',
      'Retrofit',
      'Offline-First Sync',
      'GPS Location Services',
    ],
    screenshotUrl: 'assets/images/crm.jpeg',
    links: [],
    accentColor: AppColors.emerald,
    blueprint: ArchitectureBlueprint(
      presentationLayer: 'MVVM + Lifecycle-Aware UI',
      presentationDetails: [
        'ViewModels observing Room-backed state streams for dealer check-in and visit screens',
        'Responsive Android UI supporting offline indicators and pending-sync states',
      ],
      domainLayer: 'Kotlin UseCases & Repository Contracts',
      domainDetails: [
        'Dealer check-in and field visit workflow automation rules',
        'Bidirectional sync conflict resolution coordinating local and remote updates',
      ],
      dataLayer: 'Room DB (Local Cache) & Retrofit REST APIs',
      dataDetails: [
        'Room local data caching acting as the single source of truth during outages',
        'Retrofit RESTful API client handling bidirectional synchronization with backend services',
      ],
      platformBridgeLayer: 'Android GPS & Background Location Services',
      platformBridgeDetails: [
        'Real-time GPS location services automating field dealer visit verification',
        'Lifecycle-safe background execution tuned for field workforce devices',
      ],
      architectureSpecs: {
        'State Model': 'MVVM + Clean Architecture',
        'Storage': 'Room DB (Offline Cache)',
        'Sync': 'Bidirectional Offline-First',
        'Networking': 'Retrofit + RESTful APIs',
      },
    ),
  ),

  // 2. Ghareka PMT (Shyam Steel)
  const EnterpriseCaseStudy(
    title: 'Ghareka PMT (Enterprise Field CRM)',
    company: 'Shyam Steel Industries Ltd.',
    roleAndPeriod: 'Native Android Developer · 2025 – Present',
    platformSummary: 'Native Android · Kotlin · Jetpack Compose · MVVM',
    problemSolved:
        'Project site teams needed a modern native Android field CRM for project site check-ins, '
        'automated check-outs, continuous background GPS tracking, and daily attendance synchronization.',
    businessImpact:
        'Streamlined on-site check-in/check-out workflows and daily attendance synchronization across web '
        'and Android operations (pmt.ghareka.com).',
    techChips: [
      'Jetpack Compose',
      'Kotlin',
      'MVVM',
      'Room DB',
      'Retrofit',
      'Coroutines / Flow',
      'Foreground Services',
      'Background GPS',
    ],
    screenshotUrl: 'assets/images/ghareka_pmt.jpeg',
    links: [
      ProjectLink(
        label: 'pmt.ghareka.com',
        url: 'https://pmt.ghareka.com',
        type: ProjectLinkType.web,
      ),
    ],
    accentColor: AppColors.electricCyan,
    blueprint: ArchitectureBlueprint(
      presentationLayer: 'Declarative Jetpack Compose & Material 3',
      presentationDetails: [
        'Compose screens driven by MVVM ViewModel state flows and unidirectional data flow (UDF)',
        'Clear check-in, automated check-out, and daily attendance tracking UX',
      ],
      domainLayer: 'Site Attendance & Check-In Workflows',
      domainDetails: [
        'Project site check-in and automated check-out state coordination',
        'Daily attendance validation and synchronization orchestration',
      ],
      dataLayer: 'Room DB & Retrofit Synchronization',
      dataDetails: [
        'Room local persistence buffering site check-ins and attendance records',
        'Retrofit RESTful APIs synchronizing daily logs with pmt.ghareka.com',
      ],
      platformBridgeLayer: 'Continuous Background GPS & Foreground Services',
      platformBridgeDetails: [
        'Continuous background GPS tracking during active field shifts',
        'Android Foreground Service notification pipeline preserving reliable location updates',
      ],
      architectureSpecs: {
        'UI Engine': 'Jetpack Compose (Declarative)',
        'Architecture': 'MVVM + UDF',
        'Local DB': 'Room DB',
        'Tracking': 'Continuous Background GPS',
      },
    ),
  ),

  // 3. Ghareka Consumer App, Buildistan & Pariwar App (Shyam Steel)
  const EnterpriseCaseStudy(
    title: 'Ghareka Consumer App, Buildistan & Pariwar App',
    company: 'Shyam Steel Industries Ltd.',
    roleAndPeriod: 'Flutter Developer · 2023 – Present',
    platformSummary: 'Cross-Platform Flutter · Dart · Riverpod & BLoC',
    problemSolved:
        'Cross-platform Android and iOS ecosystem powering homeowner construction tracking & milestone timelines '
        '(Ghareka Consumer App), B2B buyer-seller procurement marketplace with Easebuzz checkout (Buildistan), '
        'and multi-tier distributor/dealer collaboration with live inventory, orders, and loyalty rewards (Pariwar App).',
    businessImpact:
        'Shipped across Google Play Store and Apple App Store, including 5K+ downloads on Buildistan and '
        'a 4.5★ rating with 5K+ downloads on Pariwar App.',
    techChips: [
      'Flutter',
      'Dart',
      'Riverpod',
      'BLoC',
      'MVVM',
      'REST APIs',
      'Firebase Push Notifications',
      'sqflite',
      'Easebuzz Payment Gateway',
    ],
    screenshotUrl: 'assets/images/ghareka.jpeg',
    links: [
      ProjectLink(
        label: 'Ghareka App',
        url: 'https://play.google.com/store/apps/details?id=com.ghreka.consumerapp',
        type: ProjectLinkType.playStore,
      ),
      ProjectLink(
        label: 'Buildistan B2B',
        url: 'https://play.google.com/store/apps/details?id=com.buildistan.b2b',
        type: ProjectLinkType.playStore,
      ),
      ProjectLink(
        label: 'Pariwar App',
        url: 'https://play.google.com/store/apps/details?id=com.shyamsteel.pariwar',
        type: ProjectLinkType.playStore,
      ),
    ],
    accentColor: AppColors.emerald,
    blueprint: ArchitectureBlueprint(
      presentationLayer: 'Flutter UI + Riverpod & BLoC',
      presentationDetails: [
        'Ghareka Consumer & Pariwar App: Riverpod state management with MVVM architecture',
        'Buildistan: Event-driven BLoC architecture for B2B procurement workflows',
      ],
      domainLayer: 'Construction, Commerce & Loyalty Flows',
      domainDetails: [
        'Real-time construction progress updates and homeowner milestone timelines',
        'Multi-tier distributor/dealer inventory, order placement, and reward point logic',
        'B2B buyer-seller trade workflows and Easebuzz checkout handling',
      ],
      dataLayer: 'RESTful APIs, sqflite & Firebase',
      dataDetails: [
        'REST API integrations powering catalogs, milestones, inventory, and orders',
        'sqflite local database persistence for Buildistan marketplace data',
        'Firebase integration and Push Notifications (FCM) across Android and iOS',
      ],
      platformBridgeLayer: 'Platform / Method Channels & Payment SDKs',
      platformBridgeDetails: [
        'Easebuzz Payment Gateway integration for cross-platform digital trade payments',
        'Platform / Method Channels bridging native Android and iOS device capabilities',
      ],
      architectureSpecs: {
        'Cross-Platform UI': 'Flutter + Dart (Android & iOS)',
        'State Management': 'Riverpod (Ghareka/Pariwar) & BLoC (Buildistan)',
        'Storage': 'sqflite + Remote REST APIs',
        'Integrations': 'Firebase FCM & Easebuzz Gateway',
      },
    ),
  ),

  // 4. Captain Logistics & Massage Club (Natit Solved Pvt. Ltd.)
  const EnterpriseCaseStudy(
    title: 'Captain Logistics & Massage Club',
    company: 'Natit Solved Pvt. Ltd.',
    roleAndPeriod: 'Android Developer (Junior) · Apr 2017 – Nov 2018',
    platformSummary: 'Native Android · Java · Google Maps API · REST APIs',
    problemSolved:
        'Fleet drivers and dispatchers needed live route updates and consignment status sync (Captain Logistics), '
        'while an on-demand in-home wellness platform (massageclub.ca) required coordinated client and therapist '
        'scheduling, geolocation-based therapist matching, treatment customization, and booking management.',
    businessImpact:
        'Delivered real-time logistics visibility for drivers and dispatchers and shipped dual client/therapist '
        'booking workflows on Play Store for massageclub.ca while resolving critical production bugs and UI bottlenecks.',
    techChips: [
      'Android SDK',
      'Java',
      'Google Maps API',
      'Background Location Services',
      'REST APIs',
      'JSON',
      'Material UI',
    ],
    screenshotUrl: 'assets/images/massageclub.jpg',
    links: [
      ProjectLink(
        label: 'Massage Club Play Store',
        url: 'https://play.google.com/store/apps/details?id=com.massageclub&hl=en',
        type: ProjectLinkType.playStore,
      ),
      ProjectLink(
        label: 'massageclub.ca',
        url: 'https://massageclub.ca',
        type: ProjectLinkType.web,
      ),
    ],
    accentColor: AppColors.electricCyan,
    blueprint: ArchitectureBlueprint(
      presentationLayer: 'Material UI & Google Maps Route Views',
      presentationDetails: [
        'Driver and dispatcher screens showing live route updates and consignment statuses',
        'Client and therapist booking flows with treatment customization and scheduling UI',
      ],
      domainLayer: 'Logistics Tracking & Booking Matching Logic',
      domainDetails: [
        'Consignment status synchronization connecting drivers and dispatchers',
        'Geolocation-based therapist matching and secure appointment booking management',
      ],
      dataLayer: 'REST APIs & JSON Serialization',
      dataDetails: [
        'RESTful API integrations powering live tracking updates and booking payloads',
        'Structured JSON parsing across treatment options, appointments, and status events',
      ],
      platformBridgeLayer: 'Google Maps API & Background Location Services',
      platformBridgeDetails: [
        'Google Maps API rendering routes and proximity-based therapist matching',
        'Background Location Services reporting real-time driver coordinates',
      ],
      architectureSpecs: {
        'Platform': 'Native Android (Java / Android SDK)',
        'Maps & Location': 'Google Maps API + Background Location',
        'Networking': 'REST APIs + JSON',
        'UI': 'Material UI + Build Verification Testing',
      },
    ),
  ),

  // 5. Staffer (Matrix Media Solution) & Drlife (DCC Services)
  const EnterpriseCaseStudy(
    title: 'Staffer & Drlife Healthcare Platform',
    company: 'Matrix Media Solution & DCC Services',
    roleAndPeriod: 'Android Developer / Associate Consultant · Nov 2018 – Sep 2020',
    platformSummary: 'Native Android · Java · Retrofit · SQLite · GPS',
    problemSolved:
        'Employee scheduling, real-time shift tracking, and field workforce management across diverse Android OS '
        'versions (Staffer), plus a customized healthcare app for appointment booking and patient record management '
        'optimized for low memory footprint across varied Android hardware (Drlife).',
    businessImpact:
        'Optimized execution speed and reduced memory leaks on low-to-mid range Android devices for Staffer while '
        'delivering responsive healthcare UI components with reduced memory footprint for Drlife.',
    techChips: [
      'Android SDK',
      'Java',
      'Retrofit',
      'REST APIs',
      'SQLite',
      'GPS Location Services',
    ],
    screenshotUrl: null,
    links: [
      ProjectLink(
        label: 'GitHub',
        url: 'https://github.com/JayDutta7',
        type: ProjectLinkType.github,
      ),
    ],
    accentColor: Color(0xFFA855F7),
    blueprint: ArchitectureBlueprint(
      presentationLayer: 'Responsive Android Layouts & Navigation',
      presentationDetails: [
        'Shift scheduling and real-time attendance UI tuned for low-to-mid range hardware',
        'Healthcare appointment booking and patient record flows with intuitive navigation',
      ],
      domainLayer: 'Workforce & Healthcare Workflows',
      domainDetails: [
        'Employee scheduling, shift tracking, and third-party API coordination (Staffer)',
        'Appointment scheduling and patient record lifecycle management (Drlife)',
      ],
      dataLayer: 'Retrofit REST APIs & SQLite Storage',
      dataDetails: [
        'Retrofit third-party REST API integrations across diverse Android OS versions',
        'SQLite local persistence supporting responsive patient record access',
      ],
      platformBridgeLayer: 'GPS Location Services & Memory Optimization',
      platformBridgeDetails: [
        'GPS Location Services driving field workforce attendance and shift tracking',
        'Memory leak mitigation and execution-speed profiling on constrained Android hardware',
      ],
      architectureSpecs: {
        'Platform': 'Native Android (Android SDK / Java)',
        'Networking': 'Retrofit + REST APIs',
        'Storage': 'SQLite',
        'Optimization': 'Low-Memory Footprint & Leak Reduction',
      },
    ),
  ),
];
