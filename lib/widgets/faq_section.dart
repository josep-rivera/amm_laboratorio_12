import 'package:flutter/cupertino.dart';
import '../theme/netflix_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class FAQSection extends StatelessWidget {
  const FAQSection({super.key});

  static const List<Map<String, String>> _faqs = [
    {
      'question': '¿Qué es Netflix?',
      'answer': 'Netflix es un servicio de streaming que ofrece una amplia variedad de series, películas, documentales y más en miles de dispositivos conectados a Internet.',
    },
    {
      'question': '¿Cuánto cuesta Netflix?',
      'answer': 'Ve Netflix en tu smartphone, tablet, smart TV, laptop o dispositivo de streaming, todo por una tarifa plana mensual. Los planes van desde S/ 28.90 al mes. Sin contratos adicionales ni compromisos.',
    },
    {
      'question': '¿Dónde puedo ver Netflix?',
      'answer': 'Ve Netflix en cualquier lugar y en cualquier momento. Accede al servicio desde tu computadora personal en Netflix.com o desde cualquier dispositivo conectado a Internet con la app de Netflix, incluyendo smart TVs, smartphones, tablets, reproductores de streaming y consolas de videojuegos.',
    },
    {
      'question': '¿Cómo cancelo?',
      'answer': 'Netflix es flexible. No hay contratos molestos ni compromisos. Puedes cancelar tu cuenta online fácilmente con dos clics. No hay cargo por cancelación: empieza o detén tu cuenta cuando quieras.',
    },
    {
      'question': '¿Qué puedo ver en Netflix?',
      'answer': 'Netflix cuenta con una extensa biblioteca de largometrajes, documentales, series, anime y premieres de Netflix, premiados por la crítica. Ve todo lo que quieras, cuando quieras.',
    },
    {
      'question': '¿Es bueno Netflix para los niños?',
      'answer': 'La experiencia de Netflix para niños está incluida en tu membresía para que los padres puedan tener tranquilidad, y los niños puedan disfrutar series y películas familiares en su propio espacio.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Preguntas frecuentes', style: NetflixTextStyles.sectionTitle),
          const SizedBox(height: 16),
          ..._faqs.map((faq) => _FAQItem(
                question: faq['question']!,
                answer: faq['answer']!,
              )),
        ],
      ),
    );
  }
}

class _FAQItem extends StatefulWidget {
  final String question;
  final String answer;

  const _FAQItem({required this.question, required this.answer});

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: NetflixColors.cardBackground,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Column(
        children: [
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => setState(() => _expanded = !_expanded),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.question,
                      style: GoogleFonts.inter(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: NetflixColors.textPrimary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  AnimatedRotation(
                    turns: _expanded ? 0.125 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: const Icon(
                      CupertinoIcons.add,
                      color: NetflixColors.textPrimary,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: _expanded
                ? Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                    child: Text(
                      widget.answer,
                      style: GoogleFonts.inter(
                        fontSize: 15,
                        color: NetflixColors.textPrimary,
                        height: 1.6,
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
