import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Icons;
import '../theme/netflix_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class FooterSection extends StatefulWidget {
  const FooterSection({super.key});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _FooterCTA(controller: _emailController),
        _FooterLinks(),
      ],
    );
  }
}

class _FooterCTA extends StatelessWidget {
  final TextEditingController controller;

  const _FooterCTA({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          Text(
            '¿Quieres ver Netflix? Ingresa tu correo para crear una cuenta o acceder al servicio.',
            textAlign: TextAlign.center,
            style: NetflixTextStyles.bodySecondary,
          ),
          const SizedBox(height: 16),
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
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  static const List<String> _links = [
    'Preguntas frecuentes',
    'Centro de ayuda',
    'Cuenta',
    'Medios de comunicación',
    'Inversores',
    'Empleo',
    'Formas de ver',
    'Términos de uso',
    'Privacidad',
    'Información legal',
    'Preferencias de cookies',
    'Avisos corporativos',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '0 800 55821',
            style: GoogleFonts.inter(
              fontSize: 15,
              color: NetflixColors.textSecondary,
              decoration: TextDecoration.underline,
              decorationColor: NetflixColors.textSecondary,
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: _links.map((link) => _FooterLink(text: link)).toList(),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              border: Border.all(color: NetflixColors.textSecondary, width: 1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(CupertinoIcons.globe, color: NetflixColors.textPrimary, size: 14),
                const SizedBox(width: 4),
                Text(
                  'Español',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: NetflixColors.textPrimary,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.keyboard_arrow_down, color: NetflixColors.textPrimary, size: 16),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Este sitio está protegido por reCAPTCHA de Google. Aplican la Política de privacidad y las Condiciones de servicio.',
            style: NetflixTextStyles.small,
          ),
          const SizedBox(height: 8),
          Text('Netflix Peru', style: NetflixTextStyles.small),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;

  const _FooterLink({required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12,
          color: NetflixColors.textSecondary,
          decoration: TextDecoration.underline,
          decorationColor: NetflixColors.textSecondary,
        ),
      ),
    );
  }
}
