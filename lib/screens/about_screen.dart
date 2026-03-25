import 'package:flutter/material.dart';
import '../utils/colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('À propos de l\'UTS'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  'assets/images/images.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.account_balance, size: 80, color: AppColors.primary);
                  },
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Université Thomas SANKARA',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Histoire',
              'L\'Université Thomas SANKARA (UTS) est une institution d\'enseignement supérieur publique du Burkina Faso, créée pour répondre aux besoins croissants en formation supérieure de qualité. Nommée en l\'honneur du leader révolutionnaire Thomas SANKARA, l\'université perpétue ses idéaux de développement, d\'excellence et de service au peuple.',
              Icons.history,
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Notre Mission',
              'Former des cadres compétents, créatifs et engagés pour le développement du Burkina Faso et de l\'Afrique. Promouvoir la recherche scientifique et l\'innovation au service du développement durable.',
              Icons.flag,
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Notre Vision',
              'Devenir une université de référence en Afrique de l\'Ouest, reconnue pour l\'excellence de ses formations, la qualité de sa recherche et son engagement pour le développement.',
              Icons.visibility,
            ),
            const SizedBox(height: 16),
            _buildSection(
              'Nos Valeurs',
              '• Excellence académique\n• Intégrité et éthique\n• Innovation et créativité\n• Engagement social\n• Respect de la diversité',
              Icons.favorite,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String title, String content, IconData icon) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(content, style: const TextStyle(fontSize: 15, height: 1.5)),
          ],
        ),
      ),
    );
  }
}