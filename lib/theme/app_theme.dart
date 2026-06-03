// ═══════════════════════════════════════════════════════════════
//  SOL & SAGE — HER SPACE
//  lib/theme/app_theme.dart
//
//  Single source of truth for ALL design decisions.
//  Edit here — changes cascade everywhere automatically.
//  Never hardcode colours, fonts, or spacing elsewhere.
// ═══════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─────────────────────────────────────────────────────────────
//  COLOUR PALETTE
// ─────────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  // Goldens
  static const Color goldDeep   = Color(0xFFB8892A); // headings, logo ring, CTAs
  static const Color gold       = Color(0xFFC9A055); // buttons, labels, icons
  static const Color goldMid    = Color(0xFFDDB96A); // hover / pressed states
  static const Color goldLight  = Color(0xFFEDD49A); // subtle tints, pill borders
  static const Color goldPale   = Color(0xFFF5E8C4); // card backgrounds, section fills

  // Greens (extremely light sage)
  static const Color greenDeep    = Color(0xFF6A8C6E); // marquee bg, accents
  static const Color greenMid     = Color(0xFF8FAE8A); // icon tints, dividers
  static const Color greenLight   = Color(0xFFC4D4C0); // tag borders, soft fills
  static const Color greenPale    = Color(0xFFEBF0E9); // section backgrounds
  static const Color greenWhisper = Color(0xFFF4F7F3); // page-level alternating bg

  // Yellows
  static const Color yellowWarm = Color(0xFFE8C96A); // CTA glow, explore button
  static const Color yellowPale = Color(0xFFFBF3D5); // hero background tint

  // Beiges & Browns
  static const Color beige      = Color(0xFFF5EDE0); // main page background
  static const Color beigeLight = Color(0xFFFAF6EE); // card backgrounds
  static const Color beigeWarm  = Color(0xFFEFE4D0); // alternating section bg
  static const Color brownDeep  = Color(0xFF3D2210); // primary text, headings
  static const Color brownMid   = Color(0xFF6B4530); // body text
  static const Color brownSoft  = Color(0xFF9A7055); // muted text, captions
  static const Color brownPale  = Color(0xFFC4A585); // borders, dividers

  // Blush (very light pink)
  static const Color blushDeep    = Color(0xFFE8C0B0); // card accents
  static const Color blush        = Color(0xFFF2D8CC); // soft fills
  static const Color blushLight   = Color(0xFFF8EBE4); // section tints
  static const Color blushWhisper = Color(0xFFFDF5F2); // card backgrounds

  // Whites
  static const Color white     = Color(0xFFFFFFFF);
  static const Color warmWhite = Color(0xFFFEFCF8); // component surfaces
  static const Color softWhite = Color(0xFFFBF8F3); // nav background

  // Space tile gradient colours
  static const Color tileCoffeeStart  = Color(0xFFC4956A);
  static const Color tileCoffeeEnd    = Color(0xFF8B5E3C);
  static const Color tileCrochetStart = Color(0xFFB5C8B0);
  static const Color tileCrochetEnd   = Color(0xFF5C7A60);
  static const Color tileLibraryStart = Color(0xFFD4BB96);
  static const Color tileLibraryEnd   = Color(0xFF9A7050);
  static const Color tileBeautyStart  = Color(0xFFECC8B8);
  static const Color tileBeautyEnd    = Color(0xFFC08880);
  static const Color tileNailsStart   = Color(0xFFA87858);
  static const Color tileNailsEnd     = Color(0xFF6B4C35);
  static const Color tileGardenStart  = Color(0xFF8AAE8A);
  static const Color tileGardenEnd    = Color(0xFF3A5A40);

  // Overlays
  static Color overlayDark   = Colors.black.withOpacity(0.72);
  static Color overlayMedium = Colors.black.withOpacity(0.45);
  static Color overlayLight  = Colors.black.withOpacity(0.18);
  static Color overlayGold   = const Color(0xFFC9A055).withOpacity(0.12);
  static Color overlayBlush  = const Color(0xFFE8C0B0).withOpacity(0.15);
}

// ─────────────────────────────────────────────────────────────
//  SPACE GRADIENT HELPERS
// ─────────────────────────────────────────────────────────────
class AppGradients {
  AppGradients._();

  static const LinearGradient hero = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.beigeLight, AppColors.yellowPale, AppColors.blushWhisper],
  );

  static const LinearGradient darkSection = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.brownDeep, Color(0xFF2A1508)],
  );

  static const LinearGradient sageSection = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.greenDeep, Color(0xFF3F5C42), Color(0xFF28402E)],
  );

  static const LinearGradient exploreButton = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.goldMid, AppColors.gold, AppColors.goldDeep],
  );

  static LinearGradient cardOverlay = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Colors.black.withOpacity(0.15),
      Colors.black.withOpacity(0.78),
    ],
    stops: const [0.0, 0.45, 1.0],
  );

  static const LinearGradient tileCoffee = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileCoffeeStart, AppColors.tileCoffeeEnd],
  );
  static const LinearGradient tileCrochet = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileCrochetStart, AppColors.tileCrochetEnd],
  );
  static const LinearGradient tileLibrary = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileLibraryStart, AppColors.tileLibraryEnd],
  );
  static const LinearGradient tileBeauty = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileBeautyStart, AppColors.tileBeautyEnd],
  );
  static const LinearGradient tileNails = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileNailsStart, AppColors.tileNailsEnd],
  );
  static const LinearGradient tileGarden = LinearGradient(
    begin: Alignment.topLeft, end: Alignment.bottomRight,
    colors: [AppColors.tileGardenStart, AppColors.tileGardenEnd],
  );
}

// ─────────────────────────────────────────────────────────────
//  TYPOGRAPHY
// ─────────────────────────────────────────────────────────────
class AppTextStyles {
  AppTextStyles._();

  // Display — Cormorant Garamond (hero titles, space names)
  static TextStyle displayHero({Color color = AppColors.brownDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 52, fontWeight: FontWeight.w300,
        color: color, height: 1.1, letterSpacing: -0.5,
      );

  static TextStyle displayLarge({Color color = AppColors.brownDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 40, fontWeight: FontWeight.w300,
        color: color, height: 1.15,
      );

  static TextStyle displayMedium({Color color = AppColors.brownDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 32, fontWeight: FontWeight.w300,
        color: color, height: 1.2,
      );

  static TextStyle displaySmall({Color color = AppColors.brownDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 26, fontWeight: FontWeight.w400,
        color: color, height: 1.25,
      );

  static TextStyle displayItalic({Color color = AppColors.brownDeep, double size = 40}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size, fontWeight: FontWeight.w300,
        fontStyle: FontStyle.italic, color: color, height: 1.2,
      );

  // Body — Jost (all UI text, labels, body copy)
  static TextStyle bodyLarge({Color color = AppColors.brownMid}) =>
      GoogleFonts.jost(
        fontSize: 16, fontWeight: FontWeight.w300,
        color: color, height: 1.85,
      );

  static TextStyle bodyMedium({Color color = AppColors.brownMid}) =>
      GoogleFonts.jost(
        fontSize: 14, fontWeight: FontWeight.w300,
        color: color, height: 1.7,
      );

  static TextStyle bodySmall({Color color = AppColors.brownSoft}) =>
      GoogleFonts.jost(
        fontSize: 12, fontWeight: FontWeight.w400,
        color: color, height: 1.6,
      );

  // Labels / eyebrows
  static TextStyle label({Color color = AppColors.gold}) =>
      GoogleFonts.jost(
        fontSize: 10, fontWeight: FontWeight.w600,
        color: color, letterSpacing: 2.8,
        height: 1.4,
      );

  static TextStyle labelMedium({Color color = AppColors.brownSoft}) =>
      GoogleFonts.jost(
        fontSize: 11, fontWeight: FontWeight.w500,
        color: color, letterSpacing: 2.0,
      );

  // Button text
  static TextStyle button({Color color = AppColors.warmWhite}) =>
      GoogleFonts.jost(
        fontSize: 12, fontWeight: FontWeight.w600,
        color: color, letterSpacing: 2.2,
      );

  // Accent italic (Lora-like via Cormorant)
  static TextStyle scriptMedium({Color color = AppColors.blushDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 18, fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic, color: color,
        letterSpacing: 0.5, height: 1.4,
      );

  static TextStyle scriptSmall({Color color = AppColors.blushDeep}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 14, fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic, color: color,
        letterSpacing: 0.3,
      );

  // Card title (space tiles)
  static TextStyle cardTitle({Color color = AppColors.white}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: 22, fontWeight: FontWeight.w400,
        color: color, height: 1.25,
      );

  static TextStyle cardSubtitle({Color color = AppColors.white}) =>
      GoogleFonts.jost(
        fontSize: 12, fontWeight: FontWeight.w300,
        color: color.withOpacity(0.75), height: 1.6,
      );
}

// ─────────────────────────────────────────────────────────────
//  SPACING
// ─────────────────────────────────────────────────────────────
class AppSpacing {
  AppSpacing._();

  static const double xs  = 4;
  static const double sm  = 8;
  static const double md  = 12;
  static const double lg  = 16;
  static const double xl  = 20;
  static const double x2l = 24;
  static const double x3l = 32;
  static const double x4l = 40;
  static const double x5l = 48;
  static const double x6l = 64;
  static const double x8l = 80;

  static const EdgeInsets screenPadding =
      EdgeInsets.symmetric(horizontal: 24, vertical: 0);

  static const EdgeInsets sectionPadding =
      EdgeInsets.symmetric(horizontal: 24, vertical: 48);

  static const EdgeInsets cardPadding =
      EdgeInsets.all(20);

  static const EdgeInsets tilePadding =
      EdgeInsets.all(20);
}

// ─────────────────────────────────────────────────────────────
//  BORDER RADIUS
// ─────────────────────────────────────────────────────────────
class AppRadius {
  AppRadius._();

  static const BorderRadius none   = BorderRadius.zero;
  static const BorderRadius sm     = BorderRadius.all(Radius.circular(4));
  static const BorderRadius md     = BorderRadius.all(Radius.circular(8));
  static const BorderRadius lg     = BorderRadius.all(Radius.circular(14));
  static const BorderRadius xl     = BorderRadius.all(Radius.circular(20));
  static const BorderRadius pill   = BorderRadius.all(Radius.circular(50));
  static const BorderRadius full   = BorderRadius.all(Radius.circular(999));
}

// ─────────────────────────────────────────────────────────────
//  SHADOWS
// ─────────────────────────────────────────────────────────────
class AppShadows {
  AppShadows._();

  static List<BoxShadow> sm = [
    BoxShadow(color: AppColors.brownDeep.withOpacity(0.07), blurRadius: 8, offset: const Offset(0, 2)),
  ];

  static List<BoxShadow> md = [
    BoxShadow(color: AppColors.brownDeep.withOpacity(0.11), blurRadius: 24, offset: const Offset(0, 6)),
  ];

  static List<BoxShadow> lg = [
    BoxShadow(color: AppColors.brownDeep.withOpacity(0.15), blurRadius: 44, offset: const Offset(0, 14)),
  ];

  static List<BoxShadow> gold = [
    BoxShadow(color: AppColors.gold.withOpacity(0.32), blurRadius: 24, offset: const Offset(0, 4)),
    BoxShadow(color: AppColors.brownDeep.withOpacity(0.12), blurRadius: 8, offset: const Offset(0, 2)),
  ];

  static List<BoxShadow> logo = [
    BoxShadow(color: AppColors.brownDeep.withOpacity(0.22), blurRadius: 40, offset: const Offset(0, 8)),
    BoxShadow(color: AppColors.gold.withOpacity(0.14), blurRadius: 0, spreadRadius: 6),
  ];
}

// ─────────────────────────────────────────────────────────────
//  DURATIONS & CURVES
// ─────────────────────────────────────────────────────────────
class AppDurations {
  AppDurations._();

  static const Duration fast   = Duration(milliseconds: 150);
  static const Duration base   = Duration(milliseconds: 280);
  static const Duration slow   = Duration(milliseconds: 480);
  static const Duration reveal = Duration(milliseconds: 700);
  static const Duration page   = Duration(milliseconds: 400);
}

class AppCurves {
  AppCurves._();

  static const Curve standard = Curves.easeInOut;
  static const Curve enter    = Curves.easeOut;
  static const Curve exit     = Curves.easeIn;
  static const Curve spring   = Curves.elasticOut;
}

// ─────────────────────────────────────────────────────────────
//  MATERIAL THEME
// ─────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.beige,
    colorScheme: ColorScheme.light(
      primary:    AppColors.gold,
      secondary:  AppColors.greenDeep,
      tertiary:   AppColors.blushDeep,
      surface:    AppColors.warmWhite,
      onPrimary:  AppColors.warmWhite,
      onSecondary: AppColors.warmWhite,
      onSurface:  AppColors.brownDeep,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.softWhite.withOpacity(0.94),
      elevation: 0,
      scrolledUnderElevation: 2,
      shadowColor: AppColors.brownDeep.withOpacity(0.08),
      iconTheme: const IconThemeData(color: AppColors.brownDeep),
      titleTextStyle: AppTextStyles.displaySmall(),
    ),
    textTheme: TextTheme(
      displayLarge:  AppTextStyles.displayHero(),
      displayMedium: AppTextStyles.displayLarge(),
      displaySmall:  AppTextStyles.displayMedium(),
      headlineLarge: AppTextStyles.displaySmall(),
      bodyLarge:     AppTextStyles.bodyLarge(),
      bodyMedium:    AppTextStyles.bodyMedium(),
      bodySmall:     AppTextStyles.bodySmall(),
      labelLarge:    AppTextStyles.label(),
      labelSmall:    AppTextStyles.labelMedium(),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.gold,
        foregroundColor: AppColors.warmWhite,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.pill),
        textStyle: AppTextStyles.button(),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.greenDeep,
        side: const BorderSide(color: AppColors.greenDeep, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.pill),
        textStyle: AppTextStyles.button(color: AppColors.greenDeep),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: AppColors.brownPale.withOpacity(0.3),
      thickness: 1,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: CupertinoPageTransitionsBuilder(),
        TargetPlatform.iOS:     CupertinoPageTransitionsBuilder(),
      },
    ),
  );
}