import 'dart:math' as math;

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _gearController;
  late final AnimationController _loadingController;
  late final AnimationController _fadeController;
  late final Animation<double> _loadingAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _gearController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    _loadingAnimation = CurvedAnimation(
      parent: _loadingController,
      curve: Curves.easeInOut,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.05),
      end: Offset.zero,
    ).animate(_fadeAnimation);

    _loadingController.forward();
    _fadeController.forward();

    Future.delayed(const Duration(milliseconds: 3200), () async {
      if (!mounted) return;

      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
      } else {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    });
  }

  @override
  void dispose() {
    _gearController.dispose();
    _loadingController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryContainer,
      body: Stack(
        children: [
          Positioned.fill(child: _BackgroundGears(animation: _gearController)),
          const Positioned.fill(child: _RadialOverlay()),
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: SlideTransition(
                position: _slideAnimation,
                child: const _SplashContent(),
              ),
            ),
          ),
          Positioned(
            bottom: 64,
            left: 48,
            right: 48,
            child: _BottomSection(loadingAnimation: _loadingAnimation),
          ),
        ],
      ),
    );
  }
}

class _BackgroundGears extends StatefulWidget {
  const _BackgroundGears({required this.animation});

  final Animation<double> animation;

  @override
  State<_BackgroundGears> createState() => _BackgroundGearsState();
}

class _BackgroundGearsState extends State<_BackgroundGears> {
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.animation,
      builder: (context, child) {
        final forwardRotation = widget.animation.value * 2 * math.pi;
        final reverseRotation = (1 - widget.animation.value) * 2 * math.pi;

        return Stack(
          children: [
            Positioned(
              top: -80,
              right: -80,
              child: Opacity(
                opacity: 0.05,
                child: Transform.rotate(
                  angle: forwardRotation,
                  child: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 400,
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: -80,
              left: -80,
              child: Opacity(
                opacity: 0.05,
                child: Transform.rotate(
                  angle: reverseRotation,
                  child: const Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 300,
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

class _RadialOverlay extends StatelessWidget {
  const _RadialOverlay();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.topLeft,
              radius: 1.5,
              colors: [Color(0xFF0B1D3A), Color(0x000B1D3A)],
            ),
          ),
          child: SizedBox.expand(),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: Alignment.bottomRight,
              radius: 1.5,
              colors: [Color(0xCC0B1D3A), Color(0x000B1D3A)],
            ),
          ),
          child: SizedBox.expand(),
        ),
      ],
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.10),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 32,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Image.asset(
            'assets/icon/no-text.png',
            width: 64,
            height: 64,
            fit: BoxFit.contain,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Hadirmok',
          style: GoogleFonts.inter(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: -0.56,
            height: 1.29,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'ENTERPRISE HRIS',
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.onPrimaryContainer,
            letterSpacing: 2.8,
          ),
        ),
      ],
    );
  }
}

class _BottomSection extends StatelessWidget {
  const _BottomSection({required this.loadingAnimation});

  final Animation<double> loadingAnimation;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: loadingAnimation,
          builder: (context, child) {
            return LinearProgressIndicator(
              value: loadingAnimation.value,
              backgroundColor: Colors.white.withValues(alpha: 0.10),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.onPrimaryContainer,
              ),
              minHeight: 2,
              borderRadius: BorderRadius.circular(2),
            );
          },
        ),
        const SizedBox(height: 16),
        Text(
          'v1.0.0',
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: Colors.white.withValues(alpha: 0.70),
            letterSpacing: 0.48,
          ),
        ),
      ],
    );
  }
}
