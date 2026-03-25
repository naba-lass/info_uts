// Modèle de données pour une Filière
class Filiere {
  final String nom;
  final String description;
  final String duree;
  final String objectifs;
  final List<String> debouches;
  final List<String> conditions;
  final List<String> diplomes;

  Filiere({
    required this.nom,
    required this.description,
    required this.duree,
    required this.objectifs,
    required this.debouches,
    required this.conditions,
    required this.diplomes,
  });
}
