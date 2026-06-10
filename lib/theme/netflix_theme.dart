import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class NetflixColors {
  static const Color background = Color(0xFF141414);
  static const Color red = Color(0xFFE50914);
  static const Color cardBackground = Color(0xFF242424);
  static const Color inputBackground = Color(0xFF333333);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB3B3B3);
  static const Color border = Color(0xFF4A4A4A);
}

class NetflixTextStyles {
  static TextStyle heroTitle = GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: NetflixColors.textPrimary,
  );

  static TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: NetflixColors.textPrimary,
  );

  static TextStyle cardTitle = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: NetflixColors.textPrimary,
  );

  static TextStyle body = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.normal,
    color: NetflixColors.textPrimary,
  );

  static TextStyle bodySecondary = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: NetflixColors.textSecondary,
  );

  static TextStyle small = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: NetflixColors.textSecondary,
  );
}
