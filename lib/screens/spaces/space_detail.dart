// lib/screens/spaces/space_detail_screen.dart
// Detail screen shown when a space tile is tapped.
// Displays full description, features list, and photo placeholder.
// Each space routes here — data driven from SpaceModel.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/app_theme.dart';
import '../../models/space_model.dart';
import '../../widgets/shared_widgets.dart';

class SpaceDetailScreen extends StatelessWidget {
  final SpaceModel space;

  const SpaceDetailScreen({super.key, required this.space});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      body: CustomScrollView(
        slivers: [
          _SpaceAppBar(space: space),
          SliverToBoxAdapter(child: _SpaceBody(space: space)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  FLEXIBLE APP BAR with gradient hero
// ─────────────────────────────────────────────────────────────
class _SpaceAppBar extends StatelessWidget {
  final SpaceModel space;

  const _SpaceAppBar({required this.space});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      stretch: true,
      backgroundColor: AppColors.softWhite.withOpacity(0.95),
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: GestureDetector(
          onTap: () => Navigator.of(context).pop(),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 16,
            ),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        stretchModes: const [StretchMode.zoomBackground],
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Background — image if available, else gradient
            if (space.imagePath != null)
              Image.asset(space.imagePath!, fit: BoxFit.cover)
            else
              DecoratedBox(
                decoration: BoxDecoration(gradient: space.gradient),
              ),

            // Dark overlay
            DecoratedBox(
              decoration: BoxDecoration(gradient: AppGradients.cardOverlay),
            ),

            // Watermark icon
            Center(
              child: Icon(
                space.icon,
                size: 100,
                color: Colors.white.withOpacity(0.1),
              ),
            ),

            // Content at bottom of app bar
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${space.number} — ${space.verb}'.toUpperCase(),
                      style: AppTextStyles.labelMedium(
                          color: Colors.white.withOpacity(0.55))
                          .copyWith(fontSize: 9, letterSpacing: 2.5),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      space.name,
                      style: AppTextStyles.displayMedium(color: Colors.white)
                          .copyWith(fontSize: 28),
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

// ─────────────────────────────────────────────────────────────
//  SPACE BODY
// ─────────────────────────────────────────────────────────────
class _SpaceBody extends StatelessWidget {
  final SpaceModel space;

  const _SpaceBody({required this.space});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSpacing.sectionPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Colour accent bar
          Container(
            height: 4,
            width: 50,
            decoration: BoxDecoration(
              gradient: space.gradient,
              borderRadius: AppRadius.pill,
            ),
          ).animate().fadeIn(duration: 500.ms).slideX(begin: -0.2, end: 0),

          const SizedBox(height: AppSpacing.x2l),

          // Full description
          Text(
            space.fullDesc,
            style: AppTextStyles.bodyLarge().copyWith(fontSize: 16, height: 1.9),
          ).animate(delay: 100.ms).fadeIn(duration: 700.ms),

          const SizedBox(height: AppSpacing.x3l),

          // Photo placeholder
          PhotoPlaceholder(
            message: 'Add your ${space.name} photo here',
            height: 200,
            gradient: space.gradient,
          ).animate(delay: 150.ms).fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.x3l),

          // Features header
          SectionLabel(
            text: 'What\'s Inside',
            icon: Icons.checklist_rounded,
          ).animate(delay: 200.ms).fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.xl),

          // Feature list
          ...space.features.asMap().entries.map((entry) {
            final i = entry.key;
            final feature = entry.value;
            return _FeatureItem(
              icon: feature.icon,
              text: feature.text,
              delay: 250 + i * 60,
            );
          }),

          const SizedBox(height: AppSpacing.x3l),

          // Back button
          Center(
            child: OutlinedButton.icon(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.arrow_back_rounded, size: 16),
              label: const Text('Back to All Spaces'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.brownMid,
                side: BorderSide(color: AppColors.brownPale.withOpacity(0.6)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                textStyle: AppTextStyles.button(color: AppColors.brownMid)
                    .copyWith(fontSize: 11),
              ),
            ),
          ).animate(delay: 500.ms).fadeIn(duration: 500.ms),

          const SizedBox(height: AppSpacing.x4l),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  FEATURE ITEM ROW
// ─────────────────────────────────────────────────────────────
class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final int delay;

  const _FeatureItem({
    required this.icon,
    required this.text,
    required this.delay,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: AppColors.goldPale,
              borderRadius: AppRadius.sm,
            ),
            child: Icon(icon, size: 16, color: AppColors.gold),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: AppSpacing.sm),
              child: Text(text, style: AppTextStyles.bodyMedium()),
            ),
          ),
        ],
      ),
    )
        .animate(delay: delay.ms)
        .fadeIn(duration: 500.ms)
        .slideX(begin: 0.1, end: 0, duration: 500.ms);
  }
}