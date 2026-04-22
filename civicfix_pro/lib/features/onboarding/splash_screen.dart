import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        context.go('/home');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppTheme.saffronCore,
              AppTheme.greenCore,
            ],
            stops: [0.1, 0.9],
          ),
        ),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Glassmorphic Logo Container
                GlassContainer(
                  width: 150,
                  height: 150,
                  borderRadius: BorderRadius.circular(40),
                  child: Center(
                    child: Icon(
                      Icons.location_city_rounded,
                      size: 80,
                      color: Colors.white.withOpacity(0.9),
                    ).animate().shake(hz: 3).scale(duration: 800.ms, curve: Curves.easeOutBack),
                  ),
                ).animate().fadeIn(duration: 600.ms),
                const SizedBox(height: 32),
                Text(
                  'CivicFix Pro',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.5, end: 0),
                const SizedBox(height: 8),
                Text(
                  'Report. Track. Fix.',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                        letterSpacing: 2,
                      ),
                ).animate().fadeIn(delay: 800.ms),
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildNeumorphicDot().animate().fadeIn(delay: 1000.ms),
                    const SizedBox(width: 8),
                    _buildNeumorphicDot().animate().fadeIn(delay: 1200.ms),
                    const SizedBox(width: 8),
                    _buildNeumorphicDot().animate().fadeIn(delay: 1400.ms),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNeumorphicDot() {
    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.5),
            blurRadius: 6,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}

// Ensure ImageFilter is imported for the SplashScreen BackdropFilter
// The file needs dart:ui. Let's add it via a quick patch if missing, or inline it.
// Note: We used ImageFilter in GlassContainer where dart:ui is imported, here we need it too.
