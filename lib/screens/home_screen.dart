import 'package:flutter/cupertino.dart';
import '../theme/netflix_theme.dart';
import '../widgets/netflix_nav_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/trending_section.dart';
import '../widgets/features_section.dart';
import '../widgets/faq_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: NetflixColors.background,
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const NetflixNavBar(),
              const HeroSection(),
              _GradientDivider(),
              const TrendingSection(),
              const FeaturesSection(),
              const FAQSection(),
              const FooterSection(),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 2,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF141414),
            Color(0xFFE50914),
            Color(0xFF141414),
          ],
        ),
      ),
    );
  }
}
