import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;
import '../theme/netflix_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  static const List<Color> _cardColors = [
    Color(0xFF1A1A2E),
    Color(0xFF16213E),
    Color(0xFF0F3460),
    Color(0xFF533483),
    Color(0xFF2C003E),
    Color(0xFF1B1B2F),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text('Tendencias', style: NetflixTextStyles.sectionTitle),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: 6,
              itemBuilder: (context, index) {
                return _TrendingCard(
                  number: index + 1,
                  color: _cardColors[index % _cardColors.length],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final int number;
  final Color color;

  const _TrendingCard({required this.number, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color,
                  color.withValues(alpha: 0.6),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: -8,
            left: -4,
            child: Text(
              '$number',
              style: GoogleFonts.inter(
                fontSize: 80,
                fontWeight: FontWeight.w900,
                color: Colors.white.withValues(alpha: 0.15),
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
