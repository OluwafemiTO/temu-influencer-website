import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ─── Color Palette ───────────────────────────────────────────────────────────

class AppColors {
  AppColors._();

  // Primary gradient colors
  static const hotPink = Color(0xFFFF2D87);
  static const coral = Color(0xFFFF6B6B);
  static const electricPurple = Color(0xFF7C3AED);
  static const deepPurple = Color(0xFF4C1D95);

  // Accent
  static const gold = Color(0xFFFFB800);
  static const softPink = Color(0xFFFF8EC4);
  static const neonCyan = Color(0xFF06B6D4);

  // Light surfaces
  static const lightBg = Color(0xFFFAF8FF);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightCardBorder = Color(0x18000000); // 10% black
  static const glassBg = Color(0x0D7C3AED); // 5% purple tint
  static const glassBorder = Color(0x14000000); // 8% black

  // Text
  static const textPrimary = Color(0xFF1A1033);
  static const textSecondary = Color(0xFF4A4458);
  static const textMuted = Color(0xFF7E7591);
}

// ─── Gradients ───────────────────────────────────────────────────────────────

class AppGradients {
  AppGradients._();

  static const heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF0E6FF),
      Color(0xFFFFE0F0),
      Color(0xFFFFEDE0),
    ],
  );

  static const buttonGradient = LinearGradient(
    colors: [AppColors.hotPink, AppColors.electricPurple],
  );

  static const cardShimmer = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      AppColors.electricPurple,
      AppColors.hotPink,
      AppColors.coral,
    ],
  );

  static const goldAccent = LinearGradient(
    colors: [AppColors.gold, Color(0xFFFFA500)],
  );

  static const subtleGlow = RadialGradient(
    colors: [
      Color(0x1AFF2D87),
      Color(0x00FF2D87),
    ],
    radius: 0.8,
  );
}

// ─── Shadows ─────────────────────────────────────────────────────────────────

class AppShadows {
  AppShadows._();

  static List<BoxShadow> glowPink = [
    BoxShadow(
      color: AppColors.hotPink.withAlpha(50),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> glowPurple = [
    BoxShadow(
      color: AppColors.electricPurple.withAlpha(35),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withAlpha(12),
      blurRadius: 16,
      spreadRadius: 0,
      offset: const Offset(0, 4),
    ),
  ];

  static List<BoxShadow> cardShadowHover = [
    BoxShadow(
      color: AppColors.hotPink.withAlpha(25),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
    BoxShadow(
      color: Colors.black.withAlpha(8),
      blurRadius: 40,
      spreadRadius: 0,
      offset: const Offset(0, 12),
    ),
  ];
}

// ─── Border Radius ───────────────────────────────────────────────────────────

class AppRadius {
  AppRadius._();

  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const pill = 100.0;
}

// ─── Text Styles ─────────────────────────────────────────────────────────────

class AppTextStyles {
  AppTextStyles._();

  static TextStyle heading1 = GoogleFonts.poppins(
    fontSize: 42,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary,
    height: 1.15,
  );

  static TextStyle heading2 = GoogleFonts.poppins(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle heading3 = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary,
    height: 1.6,
  );

  static TextStyle bodyBold = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );

  static TextStyle caption = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textMuted,
  );

  static TextStyle button = GoogleFonts.poppins(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    letterSpacing: 0.5,
  );

  static TextStyle navLink = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );
}

// ─── Theme Builder ───────────────────────────────────────────────────────────

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBg,
    colorScheme: ColorScheme.light(
      primary: AppColors.hotPink,
      secondary: AppColors.electricPurple,
      surface: AppColors.lightCard,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppColors.textPrimary,
    ),
    textTheme: TextTheme(
      displayLarge: AppTextStyles.heading1,
      headlineMedium: AppTextStyles.heading2,
      titleMedium: AppTextStyles.heading3,
      bodyLarge: AppTextStyles.body,
      bodyMedium: AppTextStyles.body,
      labelLarge: AppTextStyles.button,
    ),
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.glassBg,
      selectedColor: AppColors.hotPink.withAlpha(30),
      side: BorderSide(color: AppColors.glassBorder),
      labelStyle: AppTextStyles.caption.copyWith(color: AppColors.textPrimary),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.hotPink,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.pill),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        textStyle: AppTextStyles.button,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.lightCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
      ),
    ),
    iconTheme: const IconThemeData(color: AppColors.textSecondary),
  );
}
