import 'package:flutter/material.dart';

class ProofColors {
  const ProofColors._();

  static const flour = Color(0xFFF2EBDD);
  static const flourDeep = Color(0xFFE8DECC);
  static const paper = Color(0xFFFFFDF7);
  static const ink = Color(0xFF1E1C18);
  static const inkSoft = Color(0xFF423D34);
  static const muted = Color(0xFF7B7162);
  static const line = Color(0xFFDED2BF);
  static const lineStrong = Color(0xFFC8B89F);
  static const crust = Color(0xFFA4512F);
  static const crustDeep = Color(0xFF7D3B23);
  static const crustSoft = Color(0xFFF1D9CB);
  static const proof = Color(0xFF2F5D63);
  static const proofDeep = Color(0xFF1F4146);
  static const proofSoft = Color(0xFFDDEBEA);
  static const butter = Color(0xFFE8B85C);
  static const butterSoft = Color(0xFFF7EBCF);
  static const sage = Color(0xFF7A8B63);
  static const sageSoft = Color(0xFFE4E9DA);
  static const night = Color(0xFF1F2729);
  static const white = Color(0xFFFFFFFF);
}

class ProofText {
  const ProofText._();

  static TextStyle display(
    BuildContext context, {
    double size = 38,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double height = 0.98,
    double letterSpacing = -1.2,
    FontStyle? style,
  }) {
    return TextStyle(
      fontFamily: 'Newsreader',
      fontSize: size,
      height: height,
      letterSpacing: letterSpacing,
      fontWeight: weight,
      fontStyle: style,
      color: color ?? ProofColors.ink,
      fontVariations: [
        FontVariation('opsz', size.clamp(9, 72)),
        FontVariation('wght', weight.value.toDouble()),
      ],
    );
  }

  static TextStyle body(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 1.45,
    double letterSpacing = 0,
  }) {
    return TextStyle(
      fontFamily: 'DMSans',
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color ?? ProofColors.inkSoft,
      fontVariations: [
        FontVariation('wght', weight.value.toDouble()),
      ],
    );
  }

  static TextStyle mono(
    BuildContext context, {
    double size = 10,
    FontWeight weight = FontWeight.w500,
    Color? color,
    double height = 1.2,
    double letterSpacing = 0.6,
  }) {
    return TextStyle(
      fontFamily: 'DMMono',
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color ?? ProofColors.muted,
    );
  }
}

class ProofTheme {
  const ProofTheme._();

  static ThemeData light() {
    const scheme = ColorScheme.light(
      primary: ProofColors.proof,
      onPrimary: ProofColors.paper,
      secondary: ProofColors.crust,
      onSecondary: ProofColors.paper,
      tertiary: ProofColors.butter,
      onTertiary: ProofColors.ink,
      surface: ProofColors.flour,
      onSurface: ProofColors.ink,
      error: ProofColors.crust,
      onError: ProofColors.paper,
      outline: ProofColors.line,
      outlineVariant: ProofColors.line,
      surfaceContainer: ProofColors.flourDeep,
      surfaceContainerLowest: ProofColors.paper,
      onSurfaceVariant: ProofColors.muted,
      shadow: ProofColors.ink,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: ProofColors.flour,
      splashFactory: InkSparkle.splashFactory,
      textTheme: const TextTheme(
        bodyLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 15,
          height: 1.45,
          color: ProofColors.inkSoft,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 13,
          height: 1.4,
          color: ProofColors.inkSoft,
        ),
        labelLarge: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: ProofColors.line,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: ProofColors.ink),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: ProofColors.proof,
        selectionColor: ProofColors.proofSoft,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: ProofColors.paper,
        hintStyle: TextStyle(
          fontFamily: 'DMSans',
          fontSize: 14,
          color: ProofColors.muted.withValues(alpha: 0.8),
        ),
        contentPadding: const EdgeInsets.all(16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ProofColors.line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ProofColors.line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: ProofColors.proof, width: 1.5),
        ),
      ),
    );
  }
}
