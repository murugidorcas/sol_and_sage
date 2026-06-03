import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:sol_and_sage/models/space_model.dart';
import 'package:sol_and_sage/screens/spaces/beauty_screen.dart';
import 'package:sol_and_sage/screens/spaces/coffee_screen.dart';
import 'package:sol_and_sage/screens/spaces/crochet_screen.dart';
import 'package:sol_and_sage/screens/spaces/garden_screen.dart';
import 'package:sol_and_sage/screens/spaces/library_screen.dart';
import 'package:sol_and_sage/screens/spaces/nails_screen.dart';
import 'package:sol_and_sage/theme/app_theme.dart';
import 'package:sol_and_sage/widgets/shared_widgets.dart';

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
            const _HomeHero(),
            const _MarqueeStrip(),
            const _SpacesSection(),
            const _WelcomeBand(),
            const _ForEveryWoman(),
            const _ValuesSection(),
            const _SafetySection(),
            const _GardenLoungeCallout(),
            const _Footer(),
          ],
        ),
      ),
    );
  }
}

//  HOME HERO

class _HomeHero extends StatelessWidget {
  const _HomeHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
      decoration: const BoxDecoration(gradient: AppGradients.hero),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('WELCOME TO HER SPACE',
              style: AppTextStyles.label(color: AppColors.greenDeep))
              .animate().fadeIn(duration: 600.ms),
          const SizedBox(height: AppSpacing.lg),
          RichText(
            text: TextSpan(
              style: AppTextStyles.displayLarge(),
              children: [
                const TextSpan(text: 'Six spaces.\nOne '),
                TextSpan(
                  text: 'sanctuary.',
                  style: AppTextStyles.displayItalic(color: AppColors.goldDeep, size: 40),
                ),
              ],
            ),
          ).animate(delay: 100.ms).fadeIn(duration: 700.ms).slideY(begin: 0.12, end: 0),
          const SizedBox(height: AppSpacing.md),
          Text(
            'Every corner designed with you in mind.\nTap any space to step inside.',
            style: AppTextStyles.bodyLarge(),
          ).animate(delay: 180.ms).fadeIn(duration: 600.ms),
        ],
      ),
    );
  }
}

//  MARQUEE

class _MarqueeStrip extends StatelessWidget {
  const _MarqueeStrip();

  static const _items = [
    (Icons.coffee_outlined,        'Bakery & Coffee'),
    (Icons.palette_outlined,       'Crochet & Creative'),
    (Icons.menu_book_outlined,     'Reading & Library'),
    (Icons.auto_awesome_outlined,  'Hair & Makeup'),
    (Icons.brush_outlined,         'Nail Studio'),
    (Icons.local_florist_outlined, 'Garden & Lounge'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.greenDeep,
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: _items.length * 5,
        itemBuilder: (_, i) {
          final item = _items[i % _items.length];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                Icon(item.$1, size: 11, color: Colors.white.withOpacity(0.65)),
                const SizedBox(width: 5),
                Text(item.$2.toUpperCase(),
                    style: AppTextStyles.labelMedium(color: Colors.white.withOpacity(0.8))
                        .copyWith(fontSize: 9, letterSpacing: 1.8)),
                const SizedBox(width: 14),
                Text('·', style: TextStyle(color: Colors.white.withOpacity(0.25))),
              ],
            ),
          );
        },
      ),
    );
  }
}

//  SPACES SECTION

class _SpacesSection extends StatelessWidget {
  const _SpacesSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beige,
      padding: const EdgeInsets.fromLTRB(24, 36, 24, 44),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel(text: 'Our Spaces', icon: Icons.home_outlined)
              .animate().fadeIn(duration: 500.ms),
          const SizedBox(height: AppSpacing.sm),
          Text('Choose your corner', style: AppTextStyles.displayMedium())
              .animate(delay: 80.ms).fadeIn(duration: 600.ms),
          Text('of Her Space',
              style: AppTextStyles.displayItalic(color: AppColors.goldDeep, size: 32))
              .animate(delay: 80.ms).fadeIn(duration: 600.ms),
          const SizedBox(height: AppSpacing.sm),
          Text('Tap any space to step inside',
              style: AppTextStyles.scriptSmall(color: AppColors.brownSoft))
              .animate(delay: 120.ms).fadeIn(duration: 500.ms),
          const SizedBox(height: AppSpacing.x2l),

          // ── 2-column grid, compact tiles ──
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.55,  
            ),
            itemCount: allSpaces.length,
            itemBuilder: (context, i) => _SpaceTile(space: allSpaces[i], index: i),
          ),
        ],
      ),
    );
  }
}


//  SPACE TILE  

class _SpaceTile extends StatefulWidget {
  final SpaceModel space;
  final int index;
  const _SpaceTile({required this.space, required this.index});

  @override
  State<_SpaceTile> createState() => _SpaceTileState();
}

class _SpaceTileState extends State<_SpaceTile> {
  bool _pressed = false;

  Widget _screenFor(SpaceModel s) {
    switch (s.id) {
      case 'coffee':  return const CoffeeScreen();
      case 'crochet': return const CrochetScreen();
      case 'library': return const LibraryScreen();
      case 'beauty':  return const BeautyScreen();
      case 'nails':   return const NailsScreen();
      case 'garden':  return const GardenScreen();
      default:        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp:   (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () => Navigator.of(context).push(
        PageRouteBuilder(
          pageBuilder: (_, anim, __) => _screenFor(widget.space),
          transitionsBuilder: (_, anim, __, child) => FadeTransition(
            opacity: anim,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.05), end: Offset.zero,
              ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOut)),
              child: child,
            ),
          ),
          transitionDuration: AppDurations.page,
        ),
      ),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: AppDurations.fast,
        child: Container(
          decoration: BoxDecoration(
            gradient: widget.space.gradient,
            borderRadius: AppRadius.md,
            boxShadow: _pressed ? AppShadows.sm : AppShadows.md,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              // add photo later
              if (widget.space.imagePath != null)
                Positioned.fill(
                  child: Image.asset(widget.space.imagePath!, fit: BoxFit.cover),
                ),

              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(gradient: AppGradients.cardOverlay),
                ),
              ),

              Positioned(
                top: 8, right: 8,
                child: Icon(widget.space.icon, size: 26,
                    color: Colors.white.withOpacity(0.14)),
              ),

              Positioned(
                bottom: 0, left: 0, right: 0,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${widget.space.number}  ${widget.space.verb}'.toUpperCase(),
                              style: AppTextStyles.labelMedium(
                                  color: Colors.white.withOpacity(0.45))
                                  .copyWith(fontSize: 8, letterSpacing: 1.8),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              widget.space.name,
                              style: AppTextStyles.cardTitle()
                                  .copyWith(fontSize: 13, height: 1.2),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),

                      AnimatedContainer(
                        duration: AppDurations.fast,
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(_pressed ? 0.25 : 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.arrow_forward_rounded,
                            size: 12, color: Colors.white.withOpacity(0.9)),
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
        .animate(delay: (widget.index * 70).ms)
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.1, end: 0, duration: 500.ms);
  }
}

//  WELCOME BAND

class _WelcomeBand extends StatelessWidget {
  const _WelcomeBand();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.sageSection),
      child: Column(
        children: [
          Icon(Icons.wb_twilight_outlined, size: 36, color: AppColors.goldLight)
              .animate(onPlay: (c) => c.repeat(reverse: true))
              .moveY(begin: 0, end: -7, duration: 3.s, curve: Curves.easeInOut),
          const SizedBox(height: AppSpacing.xl),
          Text('You belong here —',
              textAlign: TextAlign.center,
              style: AppTextStyles.displayItalic(color: Colors.white, size: 28)),
          Text('wherever you are in life.',
              textAlign: TextAlign.center,
              style: AppTextStyles.displaySmall(color: AppColors.goldLight)
                  .copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppSpacing.xl),
          Text(
            'Burnout or blooming. Rebuilding or celebrating. Introverted or social. '
            'Sol & Sage holds space for all of it — no pressure, no judgment, no rush.',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge(color: Colors.white.withOpacity(0.72)),
          ),
        ],
      ),
    );
  }
}

extension on int {
  get s => null;
}

//  FOR EVERY WOMAN

class _ForEveryWoman extends StatelessWidget {
  const _ForEveryWoman();

  static const _women = [
    (Icons.book_outlined,                  'The student who needs a peaceful place to breathe'),
    (Icons.battery_charging_full_outlined, 'The professional recovering from burnout'),
    (Icons.palette_outlined,               'The creative searching for community that gets her'),
    (Icons.headphones_outlined,            'The introvert who wants people around but not overwhelm'),
    (Icons.local_florist_outlined,         'The woman rebuilding herself, one soft morning at a time'),
    (Icons.celebration_outlined,           'The woman celebrating — her wins, her friends, her life'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.blushWhisper,
      padding: AppSpacing.sectionPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel(text: 'For Every Woman', icon: Icons.star_outline_rounded),
          const SizedBox(height: AppSpacing.lg),
          RichText(
            text: TextSpan(
              style: AppTextStyles.displayMedium(),
              children: [
                const TextSpan(text: 'A space that\ntruly '),
                TextSpan(
                  text: 'sees you.',
                  style: AppTextStyles.displayItalic(color: AppColors.goldDeep, size: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'We didn\'t build Sol & Sage for a certain type of woman. '
            'We built it for all of you — at every stage, every season, every version of yourself.',
            style: AppTextStyles.bodyLarge(),
          ),
          const SizedBox(height: AppSpacing.x2l),
          const PhotoPlaceholder(
            message: 'Add your photo here —\na warm moment from inside the space',
            height: 200,
          ),
          const SizedBox(height: AppSpacing.x2l),
          for (final item in _women)
            ForEveryWomanItem(icon: item.$1, text: item.$2),
        ],
      ),
    );
  }
}

//  VALUES

class _ValuesSection extends StatelessWidget {
  const _ValuesSection();

  static const _values = [
    (Icons.shield_outlined,      '01', 'Safety',       'Emotionally and physically safe at all hours — always.'),
    (Icons.chair_outlined,       '02', 'Comfort',      'Warm and grounding — the opposite of cold and rushed.'),
    (Icons.palette_outlined,     '03', 'Creativity',   'Self-expression treated as meaningful, not superficial.'),
    (Icons.people_outlined,      '04', 'Community',    'Meet others, build friendships, feel less alone.'),
    (Icons.star_outline_rounded, '05', 'Individuality','Come as you are. Authenticity is always encouraged.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.darkSection),
      child: Column(
        children: [
          Text('What we stand for',
              style: AppTextStyles.displayItalic(color: AppColors.blush, size: 28),
              textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.x3l),
          for (final v in _values)
            ValueCard(number: v.$2, icon: v.$1, title: v.$3, description: v.$4),
        ],
      ),
    );
  }
}

//  SAFETY

class _SafetySection extends StatelessWidget {
  const _SafetySection();

  static const _pills = [
    (Icons.videocam_outlined,          'CCTV & Security'),
    (Icons.lightbulb_outline,          'Well-Lit Spaces'),
    (Icons.directions_car_outlined,    'Safe Transport'),
    (Icons.medical_services_outlined,  'Feminine Care'),
    (Icons.nightlight_outlined,        'Quiet Zones'),
    (Icons.wifi_outlined,              'Wi-Fi & Charging'),
    (Icons.accessible_outlined,        'Fully Accessible'),
    (Icons.volunteer_activism_outlined,'All Are Welcome'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.beigeWarm,
      padding: AppSpacing.sectionPadding,
      child: Column(
        children: [
          const SectionLabelCentered(text: 'Your Safety Matters', icon: Icons.shield_outlined),
          const SizedBox(height: AppSpacing.lg),
          Text('Designed with your peace in mind.',
              style: AppTextStyles.displaySmall(), textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.sm),
          Text('Every detail chosen for your comfort and security.',
              style: AppTextStyles.bodyMedium(color: AppColors.brownSoft),
              textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.x3l),
          Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            alignment: WrapAlignment.center,
            children: [for (final p in _pills) SafetyPill(icon: p.$1, label: p.$2)],
          ),
        ],
      ),
    );
  }
}

//  GARDEN LOUNGE CALLOUT

class _GardenLoungeCallout extends StatelessWidget {
  const _GardenLoungeCallout();

  static const _features = [
    (Icons.park_outlined,         'Lush natural greenery & outdoor seating'),
    (Icons.wb_twilight_outlined,  'String lights for warm evening ambience'),
    (Icons.event_outlined,        'Community events, socials & gatherings'),
    (Icons.campaign_outlined,     'Community noticeboard & local connections'),
    (Icons.handshake_outlined,    'Where women meet, talk & belong'),
    (Icons.wb_sunny_outlined,     'Perfect from morning coffee to evening socials'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSpacing.sectionPadding,
      decoration: const BoxDecoration(gradient: AppGradients.darkSection),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel(text: 'Garden & Community Lounge', icon: Icons.local_florist_outlined),
          const SizedBox(height: AppSpacing.lg),
          RichText(
            text: TextSpan(
              style: AppTextStyles.displayMedium(color: AppColors.blush),
              children: [
                const TextSpan(text: 'Where the\ncommunity '),
                TextSpan(
                  text: 'gathers.',
                  style: AppTextStyles.displayItalic(color: AppColors.goldLight, size: 32),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(
            'The heart of Sol & Sage lives outdoors. The Garden Patio doubles as our '
            'shared community lounge — open air, string lights, and natural greenery '
            'where friendships form without even trying.',
            style: AppTextStyles.bodyLarge(color: Colors.white.withOpacity(0.62)),
          ),
          const SizedBox(height: AppSpacing.x2l),
          PhotoPlaceholder(
            message: 'Your garden & lounge photo here',
            height: 180,
            gradient: AppGradients.tileGarden,
          ),
          const SizedBox(height: AppSpacing.x2l),
          for (final f in _features)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: Row(
                children: [
                  Icon(f.$1, size: 15, color: AppColors.goldLight),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(f.$2,
                        style: AppTextStyles.bodyMedium(color: Colors.white.withOpacity(0.58))),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

//  FOOTER

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.brownDeep,
      padding: const EdgeInsets.all(AppSpacing.x2l),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 36, height: 36,
                decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFF0e0906)),
                clipBehavior: Clip.antiAlias,
                child: Image.asset('assets/images/logo.jpeg', fit: BoxFit.cover),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sol & Sage',
                      style: AppTextStyles.displaySmall(color: AppColors.blush)
                          .copyWith(fontSize: 15, fontWeight: FontWeight.w600)),
                  Text('Her Space',
                      style: AppTextStyles.scriptSmall(color: AppColors.blushDeep)),
                ],
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('"Softness is welcome here."',
              style: AppTextStyles.scriptSmall(color: AppColors.blush.withOpacity(0.4))),
          const SizedBox(height: AppSpacing.xl),
          Divider(color: AppColors.gold.withOpacity(0.1)),
          const SizedBox(height: AppSpacing.lg),
          Text('© 2025 Sol & Sage — Her Space. A vision becoming real.',
              style: AppTextStyles.bodySmall(color: AppColors.blush.withOpacity(0.22))
                  .copyWith(fontSize: 10, letterSpacing: 0.8)),
        ],
      ),
    );
  }
}