// lib/screens/spaces/library_screen.dart
// Dedicated screen for the Library space.
// Extend this file with Library-specific content, bookings, galleries, etc.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../theme/app_theme.dart';
import '../../../models/space_model.dart';
import '../../../widgets/shared_widgets.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  // Pull this space's data from the single source of truth
  SpaceModel get _space => allSpaces.firstWhere((s) => s.id == 'library');

  @override
  Widget build(BuildContext context) {
    final space = _space;
    return Scaffold(
      backgroundColor: AppColors.beige,
      body: CustomScrollView(
        slivers: [
          _SpaceHeroBar(space: space),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _SpaceIntro(space: space),
                _SpaceFeatures(space: space),
                _SpacePhotoSection(space: space),
                _SpaceFooterNav(space: space),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero SliverAppBar ──────────────────────────────────────
class _SpaceHeroBar extends StatelessWidget {
  final SpaceModel space;
  const _SpaceHeroBar({required this.space});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 260,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.softWhite.withOpacity(0.95),
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(6),
            child: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 15),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Photo or gradient
            if (space.imagePath != null)
              Image.asset(space.imagePath!, fit: BoxFit.cover)
            else
              DecoratedBox(decoration: BoxDecoration(gradient: space.gradient)),

            // Overlay
            DecoratedBox(
              decoration: BoxDecoration(gradient: AppGradients.cardOverlay),
            ),

            // Watermark
            Center(
              child: Icon(space.icon, size: 90,
                  color: Colors.white.withOpacity(0.09)),
            ),

            // Title block
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${space.number}  —  ${space.verb}'.toUpperCase(),
                      style: AppTextStyles.labelMedium(
                              color: Colors.white.withOpacity(0.5))
                          .copyWith(fontSize: 8, letterSpacing: 2.4),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      space.name,
                      style: AppTextStyles.displayMedium(color: Colors.white)
                          .copyWith(fontSize: 26),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Intro block ────────────────────────────────────────────
class _SpaceIntro extends StatelessWidget {
  final SpaceModel space;
  const _SpaceIntro({required this.space});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 8),
      color: AppColors.beige,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Colour accent bar
          Container(
            height: 3, width: 44,
            decoration: BoxDecoration(
              gradient: space.gradient,
              borderRadius: AppRadius.pill,
            ),
          ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2, end: 0),
          const SizedBox(height: AppSpacing.xl),
          Text(space.fullDesc,
                  style: AppTextStyles.bodyLarge().copyWith(fontSize: 15, height: 1.9))
              .animate(delay: 80.ms)
              .fadeIn(duration: 600.ms),
        ],
      ),
    );
  }
}

// ── Features list ──────────────────────────────────────────
class _SpaceFeatures extends StatelessWidget {
  final SpaceModel space;
  const _SpaceFeatures({required this.space});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      color: AppColors.beige,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(text: "What's Inside", icon: Icons.checklist_rounded),
          const SizedBox(height: AppSpacing.xl),
          ...space.features.asMap().entries.map((e) => _FeatureRow(
                icon: e.value.icon,
                text: e.value.text,
                gradient: space.gradient,
                delay: 120 + e.key * 55,
              )),
        ],
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final LinearGradient gradient;
  final int delay;
  const _FeatureRow(
      {required this.icon,
      required this.text,
      required this.gradient,
      required this.delay});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: AppColors.goldPale,
              borderRadius: AppRadius.sm,
            ),
            child: Icon(icon, size: 15, color: AppColors.gold),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(text, style: AppTextStyles.bodyMedium()),
            ),
          ),
        ],
      ),
    )
        .animate(delay: delay.ms)
        .fadeIn(duration: 450.ms)
        .slideX(begin: 0.08, end: 0, duration: 450.ms);
  }
}

// ── Photo section ──────────────────────────────────────────
class _SpacePhotoSection extends StatelessWidget {
  final SpaceModel space;
  const _SpacePhotoSection({required this.space});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: PhotoPlaceholder(
        message: 'Add your ${space.name} photos here',
        height: 190,
        gradient: space.gradient,
      ).animate(delay: 200.ms).fadeIn(duration: 500.ms),
    );
  }
}

// ── Footer nav ─────────────────────────────────────────────
class _SpaceFooterNav extends StatelessWidget {
  final SpaceModel space;
  const _SpaceFooterNav({required this.space});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
      color: AppColors.beige,
      child: Column(
        children: [
          const GoldDivider(width: 50),
          const SizedBox(height: AppSpacing.x2l),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.grid_view_rounded, size: 15),
            label: const Text('All Spaces'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.brownMid,
              side: BorderSide(color: AppColors.brownPale.withOpacity(0.5)),
              padding:
                  const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
              textStyle: AppTextStyles.button(color: AppColors.brownMid)
                  .copyWith(fontSize: 11),
            ),
          ),
          const SizedBox(height: AppSpacing.x3l),
        ],
      ),
    );
  }
}