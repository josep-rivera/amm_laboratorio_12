import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Icons;
import '../theme/netflix_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class NetflixNavBar extends StatelessWidget {
  const NetflixNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'NETFLIX',
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              color: NetflixColors.red,
              letterSpacing: -1,
            ),
          ),
          Row(
            children: [
              _LanguageSelector(),
              const SizedBox(width: 8),
              CupertinoButton(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                color: NetflixColors.red,
                borderRadius: BorderRadius.circular(4),
                minimumSize: Size.zero,
                onPressed: () {},
                child: Text(
                  'Iniciar sesión',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: NetflixColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LanguageSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: NetflixColors.textSecondary, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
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
    );
  }
}
