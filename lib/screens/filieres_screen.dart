import 'package:flutter/material.dart';
import '../utils/data.dart';
import '../utils/colors.dart';
import 'ufr_detail_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class FilieresScreen extends StatelessWidget {
  const FilieresScreen({super.key});

  // Fonction pour ouvrir Oreille du Campus
  Future<void> _ouvrirOreilleDuCampus() async {
    final Uri url = Uri.parse('https://www.oreilleducampus.org/');
    
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      throw Exception('Impossible d\'ouvrir le lien');
    }
  }

  @override
  Widget build(BuildContext context) {
    final ufrs = UFRData.getUFRs();

    return Scaffold(
      appBar: AppBar(
        title: const Text('UFR et Filières de l\'UTS'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Liste des UFR (style Oreille du Campus)
            const Text(
              'Liste des UFR de UTS',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            ...ufrs.map((ufr) => _buildUFRCard(context, ufr)),
            
            const SizedBox(height: 32),

            // Section : Pièces à fournir
            _buildSection(
              'Pièces à Fournir pour l\'Inscription',
              Icons.folder_open,
              [
                'Acte de naissance légalisé (original)',
                'Photocopies légalisées du diplôme du Baccalauréat',
                'Relevé de notes du Baccalauréat',
                'Certificat de nationalité',
                '4 photos d\'identité récentes',
                'Certificat médical de moins de 3 mois',
                'Attestation de résidence',
                'Reçu de paiement des frais d\'inscription',
              ],
            ),
            
            const SizedBox(height: 24),

            // Section : Procédure d'inscription
            _buildProcessSection(),
            
            const SizedBox(height: 24),

            // Lien vers Oreille du Campus
            Card(
              elevation: 4,
              color: Colors.green[50],
              child: InkWell(
                onTap: _ouvrirOreilleDuCampus,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.link, color: Colors.green[800], size: 32),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Plus d\'Informations',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[900],
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Consultez Oreille du Campus pour plus de détails',
                              style: TextStyle(fontSize: 14, height: 1.4),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.green[800]),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Style Oreille du Campus - Simple et épuré
  Widget _buildUFRCard(BuildContext context, ufr) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => UFRDetailScreen(ufr: ufr),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${ufr.nom} (${ufr.nomComplet.toUpperCase()}) OUAGA 2',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<String> items) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.circle, size: 8, color: AppColors.primary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(fontSize: 15, height: 1.4),
                    ),
                  ),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessSection() {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.list_alt, color: AppColors.primary, size: 28),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Procédure d\'Inscription',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            
            _buildProcessStep(
              '1',
              'Consultation des filières',
              'Explorez les filières disponibles et leurs conditions d\'admission sur Oreille du Campus ou dans cette application.',
              AppColors.primary,
            ),
            _buildDivider(),
            
            _buildProcessStep(
              '2',
              'Constitution du dossier',
              'Rassemblez toutes les pièces justificatives demandées selon la liste ci-dessus.',
              Colors.orange,
            ),
            _buildDivider(),
            
            _buildProcessStep(
              '3',
              'Dépôt du dossier',
              'Déposez votre dossier complet au secrétariat de l\'UTS à Ouagadougou pendant la période d\'inscription (juillet à septembre).',
              AppColors.green,
            ),
            _buildDivider(),
            
            _buildProcessStep(
              '4',
              'Test d\'admission (si requis)',
              'Pour certaines filières (LIME-LISE, Hydrogéologie), passez le test d\'entrée à la date indiquée.',
              Colors.purple,
            ),
            _buildDivider(),
            
            _buildProcessStep(
              '5',
              'Résultats et inscription définitive',
              'Consultez les résultats affichés à l\'université ou sur Oreille du Campus. Si admis, finalisez votre inscription et payez les frais de scolarité.',
              Colors.teal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProcessStep(String number, String title, String description, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              number,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.grey,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        children: [
          const SizedBox(width: 20),
          Container(
            width: 2,
            height: 20,
            color: Colors.grey[300],
          ),
        ],
      ),
    );
  }
}