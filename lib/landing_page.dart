
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(flex: 3),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(width: 1.5, color: Colors.white.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Recipe Finder',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 52,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ).animate().fadeIn(duration: 800.ms).slideY(begin: -0.2),
                      const SizedBox(height: 15),
                      Text(
                        'Your culinary adventure starts here',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.lato(
                          fontSize: 18,
                          color: Colors.white70,
                        ),
                      ).animate().fadeIn(delay: 400.ms, duration: 800.ms),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 80),
            ElevatedButton(
              onPressed: () => context.go('/search'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 28),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(50),
                ),
                elevation: 12,
                shadowColor: Colors.deepOrange.withOpacity(0.6),
              ),
              child: Text(
                'Get Started',
                style: GoogleFonts.lato(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ).animate().fadeIn(delay: 800.ms, duration: 800.ms).slideY(begin: 0.5).shimmer(duration: 1500.ms),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
