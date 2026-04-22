import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color saffronCore = Color(0xFFFF9933);
  static const Color saffronLight = Color(0xFFFFB266);
  static const Color greenCore = Color(0xFF138808);
  static const Color greenLight = Color(0xFF4DB042);
  static const Color neutralWhite = Color(0xFFF5F5F5);
  static const Color darkBackground = Color(0xFF121212);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: saffronCore,
        secondary: greenCore,
        surface: neutralWhite,
        background: Colors.white,
      ),
      textTheme: GoogleFonts.robotoCondensedTextTheme(ThemeData.light().textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: saffronLight,
        secondary: greenLight,
        surface: Color(0xFF1E1E1E),
        background: darkBackground,
      ),
      textTheme: GoogleFonts.robotoCondensedTextTheme(ThemeData.dark().textTheme),
    );
  }
}

// Glassmorphism Utilities
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius? borderRadius;
  final double blur;
  final double opacity;
  final Color? color;
  final Border? border;

  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.blur = 15.0,
    this.opacity = 0.15,
    this.color,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final defaultColor = color ?? (isDark ? Colors.white : Colors.white);
    
    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius ?? BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            spreadRadius: 1,
            offset: const Offset(0, 4), // subtle 3D soft extruded shadow
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: defaultColor.withOpacity(isDark ? opacity * 0.5 : opacity),
              border: border ?? Border.all(
                color: Colors.white.withOpacity(isDark ? 0.1 : 0.4),
                width: 1.5,
              ),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  defaultColor.withOpacity(isDark ? 0.15 : 0.4),
                  defaultColor.withOpacity(isDark ? 0.05 : 0.1),
                ],
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
