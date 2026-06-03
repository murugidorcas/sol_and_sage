// lib/widgets/shared_widgets.dart
// Reusable UI components used across multiple screens.

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// ─────────────────────────────────────────────────────────────
//  SECTION LABEL  (gold eyebrow text with icon)
// ─────────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String text;
  final IconData? icon;

  const SectionLabel({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: AppColors.gold),
          const SizedBox(width: AppSpacing.sm),
        ],
        Text(text.toUpperCase(), style: AppTextStyles.label()),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SECTION LABEL — centred variant
// ─────────────────────────────────────────────────────────────
class SectionLabelCentered extends StatelessWidget {
  final String text;
  final IconData? icon;

  const SectionLabelCentered({super.key, required this.text, this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: AppColors.gold),
          const SizedBox(width: AppSpacing.sm),
        ],
        Text(text.toUpperCase(), style: AppTextStyles.label()),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  GOLD DIVIDER  (thin horizontal accent line)
// ─────────────────────────────────────────────────────────────
class GoldDivider extends StatelessWidget {
  final double width;

  const GoldDivider({super.key, this.width = 60});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 1,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [
          Colors.transparent,
          AppColors.gold,
          Colors.transparent,
        ]),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SHARED APP BAR  (nav bar used on all screens)
// ─────────────────────────────────────────────────────────────
class SolSageAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showBack;

  const SolSageAppBar({super.key, this.showBack = false});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.softWhite.withOpacity(0.94),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      titleSpacing: AppSpacing.lg,
      title: Row(
        children: [
          if (showBack) ...[
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Icon(Icons.arrow_back_ios_new_rounded,
                  size: 18, color: AppColors.brownMid),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          // Logo circle
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF120d05),
              boxShadow: AppShadows.sm,
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
          ),
          const SizedBox(width: AppSpacing.md),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Sol & Sage',
                  style: AppTextStyles.displaySmall(color: AppColors.brownDeep)
                      .copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
              Text('Her Space',
                  style: AppTextStyles.scriptSmall(color: AppColors.blushDeep)),
            ],
          ),
        ],
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Container(
          height: 1,
          color: AppColors.gold.withOpacity(0.18),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  EXPLORE BUTTON  (pulsing gold CTA)
// ─────────────────────────────────────────────────────────────
class ExploreButton extends StatefulWidget {
  final VoidCallback onTap;
  final String label;

  const ExploreButton({
    super.key,
    required this.onTap,
    this.label = 'Explore Her Space',
  });

  @override
  State<ExploreButton> createState() => _ExploreButtonState();
}

class _ExploreButtonState extends State<ExploreButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _pulseAnim,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            // Outer ripple ring
            Transform.scale(
              scale: 1.0 + _pulseAnim.value * 0.18,
              child: Opacity(
                opacity: (1 - _pulseAnim.value) * 0.35,
                child: Container(
                  width: 200, height: 56,
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.pill,
                    border: Border.all(color: AppColors.gold, width: 1.5),
                  ),
                ),
              ),
            ),
            // Inner ripple ring
            Transform.scale(
              scale: 1.0 + _pulseAnim.value * 0.09,
              child: Opacity(
                opacity: (1 - _pulseAnim.value) * 0.55,
                child: Container(
                  width: 200, height: 56,
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.pill,
                    border: Border.all(color: AppColors.gold, width: 1),
                  ),
                ),
              ),
            ),
            // The actual button
            GestureDetector(
              onTapDown: (_) => setState(() => _pressed = true),
              onTapUp: (_) => setState(() => _pressed = false),
              onTapCancel: () => setState(() => _pressed = false),
              onTap: widget.onTap,
              child: AnimatedScale(
                scale: _pressed ? 0.96 : 1.0,
                duration: AppDurations.fast,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: AppGradients.exploreButton,
                    borderRadius: AppRadius.pill,
                    boxShadow: AppShadows.gold,
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 32, vertical: 16),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(widget.label, style: AppTextStyles.button()),
                      const SizedBox(width: AppSpacing.md),
                      Icon(Icons.arrow_forward_rounded,
                          color: AppColors.warmWhite, size: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SAFETY PILL  (rounded tag for safety features)
// ─────────────────────────────────────────────────────────────
class SafetyPill extends StatelessWidget {
  final IconData icon;
  final String label;

  const SafetyPill({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.warmWhite,
        borderRadius: AppRadius.pill,
        border: Border.all(color: AppColors.gold.withOpacity(0.3)),
        boxShadow: AppShadows.sm,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.gold),
          const SizedBox(width: AppSpacing.sm),
          Text(label, style: AppTextStyles.labelMedium(color: AppColors.brownMid)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  VALUE CARD  (dark section card for core values)
// ─────────────────────────────────────────────────────────────
class ValueCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const ValueCard({
    super.key,
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.cardPadding,
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 26, color: AppColors.goldLight),
          const SizedBox(height: AppSpacing.md),
          Text(title.toUpperCase(), style: AppTextStyles.label(color: AppColors.blush)),
          const SizedBox(height: AppSpacing.sm),
          Text(description, style: AppTextStyles.bodySmall(color: AppColors.blush.withOpacity(0.55))),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  FOR EVERY WOMAN ITEM
// ─────────────────────────────────────────────────────────────
class ForEveryWomanItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const ForEveryWomanItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(icon, size: 16, color: AppColors.gold),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(text, style: AppTextStyles.bodyMedium()),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  PHOTO PLACEHOLDER  (for spaces where image not yet added)
// ─────────────────────────────────────────────────────────────
class PhotoPlaceholder extends StatelessWidget {
  final String message;
  final double? height;
  final LinearGradient? gradient;

  const PhotoPlaceholder({
    super.key,
    this.message = 'Add your photo here',
    this.height,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 300,
      decoration: BoxDecoration(
        gradient: gradient ?? const LinearGradient(
          colors: [AppColors.blush, AppColors.blushDeep],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.md,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_photo_alternate_outlined,
                size: 36, color: AppColors.brownMid.withOpacity(0.45)),
            const SizedBox(height: AppSpacing.md),
            Text(
              message,
              style: AppTextStyles.scriptSmall(
                  color: AppColors.brownMid.withOpacity(0.5)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}