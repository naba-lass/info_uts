import 'package:flutter/material.dart';
import '../models/filiere.dart';
import '../utils/colors.dart';

class FiliereDetailScreen extends StatelessWidget {
  final Filiere filiere;

  const FiliereDetailScreen({super.key, required this.filiere});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(filiere.nom),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Carte d'information principale
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.school, size: 30, color: AppColors.primary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            filiere.nom,
                            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow(Icons.access_time, 'Durée', filiere.duree),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Description
            _buildSection(
              'Description',
              Icons.description,
              filiere.description,
            ),
            const SizedBox(height: 24),

            // Objectifs
            _buildSection(
              'Objectifs de la Formation',
              Icons.flag,
              filiere.objectifs,
            ),
            const SizedBox(height: 24),

            // Conditions d'admission
            _buildListSection(
              'Conditions d\'Admission',
              Icons.assignment_turned_in,
              filiere.conditions,
              useWarningForTest: true,
            ),
            const SizedBox(height: 24),

            // Débouchés
            _buildListSection(
              'Débouchés Professionnels',
              Icons.work,
              filiere.debouches,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.grey),
        const SizedBox(width: 8),
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        Expanded(child: Text(value, style: const TextStyle(fontSize: 15))),
      ],
    );
  }

  Widget _buildSection(String title, IconData icon, String content) {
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
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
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

  Widget _buildListSection(String title, IconData icon, List<String> items, {bool useWarningForTest = false}) {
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
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map((item) {
              final isTestRequired = useWarningForTest && item.toUpperCase().contains('TEST');
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isTestRequired ? Icons.warning : Icons.check_circle,
                      color: isTestRequired ? Colors.orange : AppColors.green,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        item,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          fontWeight: isTestRequired ? FontWeight.bold : FontWeight.normal,
                          color: isTestRequired ? Colors.orange[900] : Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}