import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // N'oublie pas d'ajouter ce package
import '../utils/colors.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  // Fonctions pour rendre l'app interactive
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) throw 'Impossible d\'ouvrir $url';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact '),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bloc Localisation (Visuel)
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
                // Optionnel: ajoute une image de carte ici plus tard
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, size: 60, color: AppColors.red),
                    const SizedBox(height: 8),
                    const Text(
                      'Saaba, Burkina Faso',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Cartes d'informations mises à jour
            _buildContactCard(
              'Adresse',
              'Université Thomas SANKARA (UTS)\nRoute de Fada N\'Gourma, Saaba',
              Icons.location_on,
              AppColors.red,
              () => _launchUrl('https://maps.app.goo.gl/YourGoogleMapsLink'),
            ),
            const SizedBox(height: 16),
            _buildContactCard(
              'Téléphone',
              '+226 25 36 99 60\n+226 70 44 42 94',
              Icons.phone,
              AppColors.green,
              () => _launchUrl('tel:+22625369960'),
            ),
            const SizedBox(height: 16),
            _buildContactCard(
              'Email',
              'contact@uts.bf\nscolarite@uts.bf',
              Icons.email,
              Colors.blue,
              () => _launchUrl('mailto:contact@uts.bf'),
            ),
            const SizedBox(height: 16),
            _buildContactCard(
              'Horaires',
              'Lundi - Vendredi: 07h30 - 15h30\n(Horaires administratifs)',
              Icons.access_time,
              AppColors.orange,
              null,
            ),
            
            const SizedBox(height: 24),
            const Text(
              'Suivez-nous',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Correction de l'Overflow : Utilisation de cercles au lieu de boutons larges
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSocialIcon(Icons.facebook, Colors.blue[800]!, 'https://facebook.com/UTS'),
                _buildSocialIcon(Icons.language, Colors.blue[400]!, 'https://www.uts.bf'),
                _buildSocialIcon(Icons.camera_alt, Colors.pink, 'https://instagram.com'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget de carte amélioré
  Widget _buildContactCard(String title, String content, IconData icon, Color color, VoidCallback? onTap) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(content, style: const TextStyle(color: Colors.black87)),
                  ],
                ),
              ),
              if (onTap != null) const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  // Widget d'icône sociale compact pour éviter l'overflow
  Widget _buildSocialIcon(IconData icon, Color color, String url) {
    return CircleAvatar(
      backgroundColor: color,
      child: IconButton(
        icon: Icon(icon, color: Colors.white),
        onPressed: () => _launchUrl(url),
      ),
    );
  }
}