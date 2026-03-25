import 'filiere.dart';

class UFR {
  final String nom;
  final String nomComplet;
  final String description;
  final List<Filiere> filieres;

  UFR({
    required this.nom,
    required this.nomComplet,
    required this.description,
    required this.filieres,
  });
}