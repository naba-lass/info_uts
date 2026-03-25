import 'dart:async'; // Pour le défilement automatique
import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';
import '../utils/colors.dart';

class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});

  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage> {
  // Configuration du slider
  final PageController _pageController = PageController();
  int _currentPage = 0;
  Timer? _timer;

  // Liste des images de l'Université Thomas Sankara
  // IMPORTANT : Ajoute tes images dans assets/images/ et déclare-les dans pubspec.yaml
  final List<String> images = [
    'assets/images/imauts1.jpg',
    'assets/images/uts1.jpg',
    'assets/images/imgUts1.jpg',
    'assets/images/imuts3.jpg',
    'assets/images/oreille-du-campus.jpg',
  ];

  @override
  void initState() {
    super.initState();
    // Défilement automatique toutes les 4 secondes
    _timer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_currentPage < images.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      if (_pageController.hasClients) {
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- NOUVEAU : LE SLIDER AUTOMATIQUE ---
            Stack(
              alignment: Alignment.bottomCenter,
              children: [
                SizedBox(
                  height: 200,
                  child: PageView.builder(
                    controller: _pageController,
                    onPageChanged: (int page) {
                      setState(() {
                        _currentPage = page;
                      });
                    },
                    itemCount: images.length,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.lightBlue,
                          borderRadius: BorderRadius.circular(12),
                          image: DecorationImage(
                            image: AssetImage(images[index]),
                            fit: BoxFit.cover,
                            // Si l'image ne charge pas, on affiche l'icône par défaut
                            onError: (exception, stackTrace) => const Icon(Icons.account_balance),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Indicateurs (petits points)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(images.length, (index) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: _currentPage == index ? 20 : 8,
                        decoration: BoxDecoration(
                          color: _currentPage == index ? AppColors.primary : Colors.white70,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
            // --- FIN DU SLIDER ---

            const SizedBox(height: 20),
            const Text(
              'Bienvenue à l\'UTS',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'L\'Université Thomas SANKARA (UTS) est un établissement d\'enseignement supérieur public du Burkina Faso, offrant des formations de qualité en sciences, économie, droit et technologies de l\'information.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                StatCard(value: '5+', label: 'Filières', icon: Icons.school),
                StatCard(value: '1000+', label: 'Étudiants', icon: Icons.people),
                StatCard(value: '50+', label: 'Enseignants', icon: Icons.person),
              ],
            ),
            const SizedBox(height: 24),
          
          ],
        ),
      ),
    );
  }
}