import 'package:flutter/cupertino.dart';
import '../theme/netflix_theme.dart';

class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Más motivos para unirte', style: NetflixTextStyles.sectionTitle),
          const SizedBox(height: 16),
          const _FeatureCard(
            title: 'Disfruta en tu TV',
            description: 'Ve en smart TVs, PlayStation, Xbox, Chromecast, Apple TV, reproductores de Blu-ray y más.',
            icon: CupertinoIcons.tv,
          ),
          const _FeatureCard(
            title: 'Descarga tus series para verlas offline',
            description: 'Guarda tu contenido favorito y siempre tendrás algo para ver.',
            icon: CupertinoIcons.arrow_down_circle,
          ),
          const _FeatureCard(
            title: 'Disfruta donde quieras',
            description: 'Películas y series ilimitadas en tu teléfono, tablet, laptop y TV.',
            icon: CupertinoIcons.device_phone_portrait,
          ),
          const _FeatureCard(
            title: 'Crea perfiles para niños',
            description: 'Los niños tendrán su propio espacio con entretenimiento familiar.',
            icon: CupertinoIcons.smiley,
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const _FeatureCard({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: NetflixColors.cardBackground,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: NetflixColors.border.withValues(alpha: 0.4), width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: NetflixTextStyles.cardTitle),
                const SizedBox(height: 8),
                Text(description, style: NetflixTextStyles.bodySecondary),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Icon(icon, color: NetflixColors.red, size: 40),
        ],
      ),
    );
  }
}
