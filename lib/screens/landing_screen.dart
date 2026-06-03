// lib/screens/landing_screen.dart
// Full-viewport landing screen.
// Shows logo, brand name, description, and the pulsing Explore Her Space button.
// Routes to HomeScreen on button tap.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../widgets/shared_widgets.dart';
import 'home_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.beige,
      body: Stack(
        children: [

          // ── Background mesh gradient ──
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.beigeLight,
                    AppColors.yellowPale,
                    AppColors.blushWhisper,
                    AppColors.greenWhisper,
                  ],
                  stops: [0.0, 0.35, 0.65, 1.0],
                ),
              ),
            ),
          ),

          // ── Decorative arc circles ──
          Positioned(
            top: -120, left: -100,
            child: _Arc(size: 400, color: AppColors.gold.withOpacity(0.1)),
          ),
          Positioned(
            bottom: -80, right: -80,
            child: _Arc(size: 300, color: AppColors.greenMid.withOpacity(0.1)),
          ),
          Positioned(
            top: size.height * 0.2, right: size.width * 0.08,
            child: _Arc(size: 120, color: AppColors.blushDeep.withOpacity(0.2)),
          ),
          Positioned(
            top: size.height * 0.6, left: size.width * 0.06,
            child: _Arc(size: 70, color: AppColors.gold.withOpacity(0.12)),
          ),

          // ── Dot grid pattern (subtle) ──
          Positioned.fill(
            child: CustomPaint(painter: _DotGridPainter()),
          ),

          // ── Main scrollable content ──
          SafeArea(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: size.height),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      Expanded(
                        child: _HeroContent(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  HERO CONTENT
// ─────────────────────────────────────────────────────────────
class _HeroContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.x2l, vertical: AppSpacing.x4l),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          const SizedBox(height: AppSpacing.x3l),

          // Logo with pulsing ring
          _LogoWithRing()
              .animate()
              .fadeIn(duration: 900.ms)
              .slideY(begin: -0.15, end: 0, duration: 900.ms, curve: Curves.easeOut),

          const SizedBox(height: AppSpacing.x2l),

          // Brand name
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: AppTextStyles.displayHero(),
              children: [
                const TextSpan(text: 'Sol '),
                TextSpan(
                  text: '& ',
                  style: AppTextStyles.displayHero(color: AppColors.gold),
                ),
                const TextSpan(text: 'Sage'),
              ],
            ),
          )
              .animate(delay: 150.ms)
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.2, end: 0, duration: 800.ms),

          const SizedBox(height: AppSpacing.sm),

          // Tagline
          Text(
            '— Her Space —',
            style: AppTextStyles.scriptMedium(color: AppColors.blushDeep)
                .copyWith(fontSize: 20),
          )
              .animate(delay: 220.ms)
              .fadeIn(duration: 700.ms),

          const SizedBox(height: AppSpacing.x2l),

          // Gold divider
          const GoldDivider(width: 60)
              .animate(delay: 300.ms)
              .fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.x2l),

          // Description
          Text(
            'A women\'s lifestyle sanctuary where comfort, creativity, '
            'beauty, and belonging exist in one warm, welcoming place.\n\n'
            'Designed for women at every stage of life — a safe haven '
            'to rest, create, connect, and simply be.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge(color: AppColors.brownMid)
                .copyWith(fontSize: 15, height: 1.9),
          )
              .animate(delay: 350.ms)
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.15, end: 0, duration: 800.ms),

          const SizedBox(height: AppSpacing.x3l),

          // Pillars row
          _PillarRow()
              .animate(delay: 450.ms)
              .fadeIn(duration: 700.ms),

          const SizedBox(height: AppSpacing.x4l),

          // ── EXPLORE BUTTON ──
          ExploreButton(
            onTap: () => Navigator.of(context).push(
              PageRouteBuilder(
                pageBuilder: (_, anim, __) => const HomeScreen(),
                transitionsBuilder: (_, anim, __, child) => FadeTransition(
                  opacity: anim,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, 0.04),
                      end: Offset.zero,
                    ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                    child: child,
                  ),
                ),
                transitionDuration: AppDurations.page,
              ),
            ),
          )
              .animate(delay: 550.ms)
              .fadeIn(duration: 700.ms)
              .slideY(begin: 0.2, end: 0, duration: 700.ms),

          const SizedBox(height: AppSpacing.lg),

          // Hint text below button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.touch_app_outlined, size: 13, color: AppColors.brownSoft.withOpacity(0.6)),
              const SizedBox(width: AppSpacing.sm),
              Text(
                'Tap to step inside',
                style: AppTextStyles.bodySmall(color: AppColors.brownSoft.withOpacity(0.6))
                    .copyWith(letterSpacing: 1.5),
              ),
            ],
          )
              .animate(delay: 1200.ms)
              .fadeIn(duration: 800.ms),

          const SizedBox(height: AppSpacing.x4l),

        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  LOGO WITH PULSING GOLD RING
// ─────────────────────────────────────────────────────────────
class _LogoWithRing extends StatefulWidget {
  @override
  State<_LogoWithRing> createState() => _LogoWithRingState();
}

class _LogoWithRingState extends State<_LogoWithRing>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    )..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          Opacity(
            opacity: 0.15 + _anim.value * 0.25,
            child: Container(
              width: 156 + _anim.value * 16,
              height: 156 + _anim.value * 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: 1),
              ),
            ),
          ),
          // Inner ring
          Opacity(
            opacity: 0.25 + _anim.value * 0.2,
            child: Container(
              width: 144,
              height: 144,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.gold, width: 1.5),
              ),
            ),
          ),
          // Logo image
          Container(
            width: 128, height: 128,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF120d05),
              boxShadow: AppShadows.logo,
            ),
            clipBehavior: Clip.antiAlias,
            child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  FIVE PILLARS ROW
// ─────────────────────────────────────────────────────────────
class _PillarRow extends StatelessWidget {
  static const _pillars = [
    (icon: Icons.coffee_outlined,       label: 'Sip'),
    (icon: Icons.palette_outlined,      label: 'Create'),
    (icon: Icons.menu_book_outlined,    label: 'Read'),
    (icon: Icons.auto_awesome_outlined, label: 'Glow'),
    (icon: Icons.people_outlined,       label: 'Connect'),
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < _pillars.length; i++) ...[
          _Pillar(icon: _pillars[i].icon, label: _pillars[i].label),
          if (i < _pillars.length - 1)
            Container(
              width: 1, height: 28,
              color: AppColors.brownPale.withOpacity(0.4),
              margin: const EdgeInsets.symmetric(horizontal: 12),
            ),
        ],
      ],
    );
  }
}

class _Pillar extends StatelessWidget {
  final IconData icon;
  final String label;

  const _Pillar({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 22, color: AppColors.gold),
        const SizedBox(height: AppSpacing.sm),
        Text(
          label.toUpperCase(),
          style: AppTextStyles.labelMedium(color: AppColors.brownSoft)
              .copyWith(fontSize: 9, letterSpacing: 1.8),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  DECORATIVE ARC CIRCLE
// ─────────────────────────────────────────────────────────────
class _Arc extends StatelessWidget {
  final double size;
  final Color color;

  const _Arc({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 1),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  DOT GRID BACKGROUND PAINTER
// ─────────────────────────────────────────────────────────────
class _DotGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gold.withOpacity(0.08)
      ..style = PaintingStyle.fill;

    const spacing = 40.0;
    const radius = 1.2;

    for (double x = spacing; x < size.width; x += spacing) {
      for (double y = spacing; y < size.height; y += spacing) {
        // Fade dots near edges
        final dx = (x / size.width - 0.5).abs();
        final dy = (y / size.height - 0.5).abs();
        final dist = (dx * dx + dy * dy);
        if (dist < 0.25) {
          canvas.drawCircle(Offset(x, y), radius, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_DotGridPainter oldDelegate) => false;
}