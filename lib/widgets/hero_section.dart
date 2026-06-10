import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import '../theme/netflix_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 520,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF1A0000),
                Color(0xFF2D0A0A),
                Color(0xFF1A0000),
                Color(0xFF141414),
              ],
              stops: [0.0, 0.3, 0.6, 1.0],
            ),
          ),
        ),
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.6),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.8),
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 80),
              Text(
                'Películas y series ilimitadas y mucho más',
                textAlign: TextAlign.center,
                style: NetflixTextStyles.heroTitle,
              ),
              const SizedBox(height: 16),
              Text(
                'A partir de S/ 28.90. Cancela cuando quieras.',
                textAlign: TextAlign.center,
                style: NetflixTextStyles.body,
              ),
              const SizedBox(height: 24),
              Text(
                '¿Quieres ver Netflix? Ingresa tu correo para crear una cuenta o acceder al servicio.',
                textAlign: TextAlign.center,
                style: NetflixTextStyles.bodySecondary,
              ),
              const SizedBox(height: 16),
              _EmailCTA(controller: _emailController),
            ],
          ),
        ),
      ],
    );
  }
}

class _EmailCTA extends StatelessWidget {
  final TextEditingController controller;

  const _EmailCTA({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CupertinoTextField(
          controller: controller,
          placeholder: 'Correo electrónico',
          placeholderStyle: GoogleFonts.inter(
            fontSize: 14,
            color: NetflixColors.textSecondary,
          ),
          style: GoogleFonts.inter(
            fontSize: 14,
            color: NetflixColors.textPrimary,
          ),
          keyboardType: TextInputType.emailAddress,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: NetflixColors.inputBackground,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: NetflixColors.border, width: 1),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: CupertinoButton(
            padding: const EdgeInsets.symmetric(vertical: 14),
            color: NetflixColors.red,
            borderRadius: BorderRadius.circular(4),
            onPressed: () {},
            child: Text(
              'Comenzar ›',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: NetflixColors.textPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
