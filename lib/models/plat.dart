class Plat {
  String nom;
  double prix;
  bool estVegetarien;

  Plat(this.nom, this.prix, this.estVegetarien) {
    if (prix < 0) {
      throw ArgumentError('Le prix ne peut pas être négatif.');
    }
  }


  double get prixFinal => prix;

  String toString() {
    String type = estVegetarien ? 'Végétarien' : 'Non-végétarien';
    return '${nom.padRight(20)} | ${prixFinal.toStringAsFixed(2)} | $type';
  }
}
