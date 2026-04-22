import 'plat.dart';

class PlatSpecial extends Plat {
  double tauxReduction;

  PlatSpecial(String nom, double prix, bool estVegetarien, this.tauxReduction)
      : super(nom, prix, estVegetarien) {
    if (tauxReduction < 0 || tauxReduction > 1) {
      throw ArgumentError('Le taux de réduction doit être entre 0 et 1.');
    }
  }

  double get prixFinal => prix * (1 - tauxReduction);
  String toString() {
    String type = estVegetarien ? 'Végétarien' : 'Non-végétarien';
    int pourcentage = (tauxReduction * 100).toInt();
    return '${nom.padRight(20)} | ${prix.toStringAsFixed(2)}€ → ${prixFinal.toStringAsFixed(2)} (-$pourcentage%) | $type Spécial';
  }
}
