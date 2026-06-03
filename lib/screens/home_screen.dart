// lib/screens/home_screen.dart
// Main home screen after landing.
// Shows all 6 spaces as tappable cards, plus welcome, values,
// for-every-woman, safety, and garden lounge sections.

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sol_and_sage/screens/spaces/space_detail.dart';
import '../theme/app_theme.dart';
import '../models/space_model.dart';
import '../widgets/shared_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.beige,
      appBar: const SolSageAppBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _HomeHero(),
            _MarqueeStrip(),
            _SpacesSection(),
            _WelcomeBand(),
            _ForEveryWoman(),
            _ValuesSection(),
            _SafetySection(),
            _GardenLoungeCallout(),
            _Footer(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  HOME HERO  (smaller hero at top of home)
// ─────────────────────────────────────────────────────────────
class _HomeHero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 36, 24, 36),
      decoration: const BoxDecoration(
        gradient: AppGradients.hero,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'WELCOME TO HER SPACE',
            style: AppTextStyles.label(color: AppColors.greenDeep),
          ).animate().fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.lg),

          RichText(
            text: TextSpan(
              style: AppTextStyles.displayLarge(),
              children: [
                const TextSpan(text: 'Six spaces.\nOne '),
                TextSpan(
                  text: 'sanctuary.',
                  style: AppTextStyles.displayItalic(
                      color: AppColors.goldDeep, size: 40),
                ),
              ],
            ),
          ).animate(delay: 100.ms).fadeIn(duration: 700.ms).slideY(begin: 0.15, end: 0),

          const SizedBox(height: AppSpacing.lg),

          Text(
            'Every corner of Sol & Sage was designed with you in mind. '
            'Tap any space below to discover what\'s inside.',
            style: AppTextStyles.bodyLarge(),
          ).animate(delay: 200.ms).fadeIn(duration: 700.ms),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  MARQUEE STRIP
// ─────────────────────────────────────────────────────────────
class _MarqueeStrip extends StatelessWidget {
  static const _items = [
    (Icons.coffee_outlined,       'Bakery & Coffee'),
    (Icons.palette_outlined,      'Crochet & Creative'),
    (Icons.menu_book_outlined,    'Reading & Library'),
    (Icons.auto_awesome_outlined, 'Hair & Makeup'),
    (Icons.brush_outlined,        'Nail Studio'),
    (Icons.local_florist_outlined, 'Garden & Lounge'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.greenDeep,
      padding: const EdgeInsets.symmetric(vertical: 10),
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _items.length * 4,
        itemBuilder: (_, i) {
          final item = _items[i % _items.length];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(item.$1, size: 13, color: Colors.white.withOpacity(0.7)),
                const SizedBox(width: 6),
                Text(
                  item.$2.toUpperCase(),
                  style: AppTextStyles.labelMedium(color: Colors.white.withOpacity(0.85))
                      .copyWith(fontSize: 10),
                ),
                const SizedBox(width: 16),
                Text('·', style: TextStyle(color: Colors.white.withOpacity(0.3))),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SPACES SECTION — 6 tappable cards
// ─────────────────────────────────────────────────────────────
class _SpacesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beige,
      padding: const EdgeInsets.fromLTRB(24, 40, 24, 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel(
            text: 'Our Spaces',
            icon: Icons.home_outlined,
          ).animate().fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.md),

          Text(
            'Choose your corner\nof Her Space',
            style: AppTextStyles.displayMedium(),
          ).animate(delay: 100.ms).fadeIn(duration: 700.ms),

          const SizedBox(height: AppSpacing.sm),

          Text(
            'Tap any space to discover what\'s inside',
            style: AppTextStyles.scriptSmall(color: AppColors.brownSoft),
          ).animate(delay: 150.ms).fadeIn(duration: 600.ms),

          const SizedBox(height: AppSpacing.x3l),

          // Grid of space tiles
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemCount: allSpaces.length,
            itemBuilder: (context, index) {
              return _SpaceTile(space: allSpaces[index], index: index);
            },
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SPACE TILE — tappable card for each space
// ─────────────────────────────────────────────────────────────
class _SpaceTile extends StatefulWidget {
  final SpaceModel space;
  final int index;

  const _SpaceTile({required this.space, required this.index});

  @override
  State<_SpaceTile> createState() => _SpaceTileState();
}

class _SpaceTileState extends State<_SpaceTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            pageBuilder: (_, anim, __) =>
                SpaceDetailScreen(space: widget.space),
            transitionsBuilder: (_, anim, __, child) => FadeTransition(
              opacity: anim,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.06),
                  end: Offset.zero,
                ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
                child: child,
              ),
            ),
            transitionDuration: AppDurations.page,
          ),
        );
      },
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: AppDurations.fast,
        child: AnimatedContainer(
          duration: AppDurations.base,
          decoration: BoxDecoration(
            gradient: widget.space.gradient,
            borderRadius: AppRadius.lg,
            boxShadow: _pressed ? AppShadows.sm : AppShadows.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // Background image (if available) or gradient
              if (widget.space.imagePath != null)
                Positioned.fill(
                  child: Image.asset(widget.space.imagePath!, fit: BoxFit.cover),
                ),

              // Dark gradient overlay
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: AppGradients.cardOverlay),
                ),
              ),

              // Watermark icon
              Positioned(
                top: 12, right: 12,
                child: Icon(
                  widget.space.icon,
                  size: 48,
                  color: Colors.white.withOpacity(0.12),
                ),
              ),

              // Content
              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Padding(
                  padding: AppSpacing.tilePadding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Number + verb
                      Text(
                        '${widget.space.number} — ${widget.space.verb}',
                        style: AppTextStyles.labelMedium(
                            color: Colors.white.withOpacity(0.5))
                            .copyWith(fontSize: 9, letterSpacing: 2.0),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      // Space name
                      Text(
                        widget.space.name,
                        style: AppTextStyles.cardTitle(),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      // Short description
                      Text(
                        widget.space.shortDesc,
                        style: AppTextStyles.cardSubtitle(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      // Arrow CTA
                      AnimatedOpacity(
                        opacity: _pressed ? 1.0 : 0.0,
                        duration: AppDurations.fast,
                        child: Row(
                          children: [
                            Text(
                              'DISCOVER',
                              style: AppTextStyles.label(color: AppColors.goldLight)
                                  .copyWith(fontSize: 9),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            Icon(Icons.arrow_forward_rounded,
                                size: 12, color: AppColors.goldLight),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate(delay: (widget.index * 80).ms)
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.15, end: 0, duration: 600.ms);
  }
}

// ─────────────────────────────────────────────────────────────
//  WELCOME BAND  (sage green section)
// ─────────────────────────────────────────────────────────────
class _WelcomeBand extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.sageSection),
      child: Column(
        children: [
          Icon(Icons.wb_twilight_outlined, size: 40, color: AppColors.goldLight)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .moveY(begin: 0, end: -8, duration: 3.s, curve: Curves.easeInOut),

          const SizedBox(height: AppSpacing.xl),

          Text(
            'You belong here —',
            textAlign: TextAlign.center,
            style: AppTextStyles.displayItalic(color: Colors.white, size: 30),
          ),
          Text(
            'wherever you are in life.',
            textAlign: TextAlign.center,
            style: AppTextStyles.displaySmall(color: AppColors.goldLight)
                .copyWith(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: AppSpacing.xl),

          Text(
            'Burnout or blooming. Rebuilding or celebrating. Introverted or social. '
            'Sol & Sage holds space for all of it — no pressure, no judgment, no rush. '
            'Just warmth, community, and the freedom to simply exist.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge(color: Colors.white.withOpacity(0.75)),
          ),
        ],
      ),
    );
  }
}

extension on int {
  get s => null;
}

// ─────────────────────────────────────────────────────────────
//  FOR EVERY WOMAN SECTION
// ─────────────────────────────────────────────────────────────
class _ForEveryWoman extends StatelessWidget {
  static const _women = [
    (Icons.book_outlined,            'The student who needs a peaceful place to breathe'),
    (Icons.battery_charging_full_outlined, 'The professional recovering from burnout'),
    (Icons.palette_outlined,         'The creative searching for a community that gets her'),
    (Icons.headphones_outlined,      'The introvert who wants people around but not overwhelm'),
    (Icons.local_florist_outlined,   'The woman rebuilding herself, one soft morning at a time'),
    (Icons.celebration_outlined,     'The woman celebrating — her wins, her friends, her life'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.blushWhisper,
      padding: AppSpacing.sectionPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel(
            text: 'For Every Woman',
            icon: Icons.star_outline_rounded,
          ),
          const SizedBox(height: AppSpacing.lg),
          RichText(
            text: TextSpan(
              style: AppTextStyles.displayMedium(),
              children: [
                const TextSpan(text: 'A space that\ntruly '),
                TextSpan(
                  text: 'sees you.',
                  style: AppTextStyles.displayItalic(
                      color: AppColors.goldDeep, size: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'We didn\'t build Sol & Sage for a certain type of woman. '
            'We built it for all of you — at every stage, every season, '
            'every version of yourself. Inclusive, judgment-free, and always warm.',
            style: AppTextStyles.bodyLarge(),
          ),
          const SizedBox(height: AppSpacing.x2l),

          // Photo placeholder
          const PhotoPlaceholder(
            message: 'Add your photo here —\na warm moment from inside the space',
            height: 220,
          ),

          const SizedBox(height: AppSpacing.x2l),

          // Women list
          for (final item in _women)
            ForEveryWomanItem(icon: item.$1, text: item.$2),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  VALUES SECTION
// ─────────────────────────────────────────────────────────────
class _ValuesSection extends StatelessWidget {
  static const _values = [
    (Icons.shield_outlined,       '01', 'Safety',       'Emotionally and physically safe at all hours — always.'),
    (Icons.chair_outlined,        '02', 'Comfort',      'Warm, grounding and welcoming — the opposite of rushed.'),
    (Icons.palette_outlined,      '03', 'Creativity',   'Self-expression treated as meaningful, not superficial.'),
    (Icons.people_outlined,       '04', 'Community',    'Meet others, build friendships, feel less alone.'),
    (Icons.star_outline_rounded,  '05', 'Individuality','Come as you are. Authenticity is always encouraged.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.darkSection),
      child: Column(
        children: [
          Text(
            'What we stand for',
            style: AppTextStyles.displayItalic(color: AppColors.blush, size: 30),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.x3l),
          for (final v in _values)
            ValueCard(
              number: v.$2,
              icon: v.$1,
              title: v.$3,
              description: v.$4,
            ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  SAFETY SECTION
// ─────────────────────────────────────────────────────────────
class _SafetySection extends StatelessWidget {
  static const _pills = [
    (Icons.videocam_outlined,      'CCTV & Security'),
    (Icons.lightbulb_outline,      'Well-Lit Spaces'),
    (Icons.directions_car_outlined,'Safe Transport'),
    (Icons.medical_services_outlined,'Feminine Care'),
    (Icons.nightlight_outlined,    'Quiet Zones'),
    (Icons.wifi_outlined,          'Wi-Fi & Charging'),
    (Icons.accessible_outlined,    'Fully Accessible'),
    (Icons.volunteer_activism_outlined,'All Are Welcome'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beigeWarm,
      padding: AppSpacing.sectionPadding,
      child: Column(
        children: [
          const SectionLabelCentered(
            text: 'Your Safety Matters',
            icon: Icons.shield_outlined,
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'Designed with your peace in mind.',
            style: AppTextStyles.displaySmall(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Every detail was chosen for your comfort and security.',
            style: AppTextStyles.bodyMedium(color: AppColors.brownSoft),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.x3l),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            alignment: WrapAlignment.center,
            children: [
              for (final pill in _pills)
                SafetyPill(icon: pill.$1, label: pill.$2),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
//  GARDEN & COMMUNITY LOUNGE CALLOUT
// ─────────────────────────────────────────────────────────────
class _GardenLoungeCallout extends StatelessWidget {
  static const _features = [
    (Icons.park_outlined,          'Lush natural greenery & outdoor seating'),
    (Icons.wb_twilight_outlined,   'String lights for warm evening ambience'),
    (Icons.event_outlined,         'Community events, socials & gatherings'),
    (Icons.campaign_outlined,      'Community noticeboard & local connections'),
    (Icons.handshake_outlined,     'Where women meet, talk & belong'),
    (Icons.wb_sunny_outlined,      'Perfect from morning coffee to evening socials'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.darkSection),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionLabel(
            text: 'Garden & Community Lounge',
            icon: Icons.local_florist_outlined,
          ),
          const SizedBox(height: AppSpacing.lg),
          RichText(
            text: TextSpan(
              style: AppTextStyles.displayMedium(color: AppColors.blush),
              children: [
                const TextSpan(text: 'Where the\ncommunity '),
                TextSpan(
                  text: 'gathers.',
                  style: AppTextStyles.displayItalic(
                      color: AppColors.goldLight, size: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'The heart of Sol & Sage lives outdoors. The Garden Patio '
            'doubles as our shared community lounge — open air, string lights, '
            'and natural greenery creating the perfect atmosphere for '
            'friendships to form naturally.',
            style: AppTextStyles.bodyLarge(
                color: Colors.white.withOpacity(0.65)),
          ),
          const SizedBox(height: AppSpacing.x2l),

          // Photo placeholder
          PhotoPlaceholder(
            message: 'Your garden & lounge photo here',
            height: 200,
            gradient: const LinearGradient(
              colors: [AppColors.tileGardenStart, AppColors.tileGardenEnd],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),

          const SizedBox(height: AppSpacing.x2l),

          for (final f in _features)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Row(
                children: [
                  Icon(f.$1, size: 16, color: AppColors.goldLight),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      f.$2,
                      style: AppTextStyles.bodyMedium(
                          color: Colors.white.withOpacity(0.6)),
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

// ─────────────────────────────────────────────────────────────
//  FOOTER
// ─────────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.brownDeep,
      padding: const EdgeInsets.all(AppSpacing.x2l),
      child: Column(
        children: [
          // Logo + brand
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 38, height: 38,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF0e0906),
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sol & Sage',
                      style: AppTextStyles.displaySmall(color: AppColors.blush)
                          .copyWith(fontSize: 16, fontWeight: FontWeight.w600)),
                  Text('Her Space',
                      style: AppTextStyles.scriptSmall(color: AppColors.blushDeep)),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            '"Softness is welcome here."',
            style: AppTextStyles.scriptSmall(color: AppColors.blush.withOpacity(0.45)),
          ),
          const SizedBox(height: AppSpacing.xl),
          Divider(color: AppColors.gold.withOpacity(0.12)),
          const SizedBox(height: AppSpacing.lg),
          Text(
            '© 2025 Sol & Sage — Her Space. A vision becoming real.',
            style: AppTextStyles.bodySmall(
                color: AppColors.blush.withOpacity(0.25))
                .copyWith(fontSize: 10, letterSpacing: 0.8),
          ),
        ],
      ),
    );
  }
}