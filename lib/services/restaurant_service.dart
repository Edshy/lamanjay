import '../models/plat_special.dart';
import '../models/plat.dart';


class RestaurantService {
  final List<Plat> _plats = [];
  final List<Plat> _commande = [];


  //metod yo 
  void ajouterPlat(Plat p) {
    _plats.add(p);
    print('Plat "${p.nom}" ajouté au menu.');
  }

  void afficherTousLesPlats() {
    if (_plats.isEmpty) {
      print('Aucun plat disponible.');
      return;
    }
    
    print('MENU LAMANJAY');
    
    for (int i = 0; i < _plats.length; i++) {
      print('  ${(i + 1).toString().padLeft(2)}. ${_plats[i]}');
    }
  }

  List<Plat> filtrerVegetariens() {
    return _plats.where((p) => p.estVegetarien).toList();
  }

  List<Plat> filtrerNonVegetariens() {
    return _plats.where((p) => !p.estVegetarien).toList();
  }

  List<Plat> filtrerParPrix(double x) {
    return _plats.where((p) => p.prixFinal > x).toList();
  }

  
  Plat? getPlatParNom(String nom) {
    try {
      return _plats.firstWhere(
        (p) => p.nom.toLowerCase() == nom.toLowerCase(),
      );
    } catch (_) {
      return null;
    }
  }


  void ajouterALaCommande(String nom) {
    Plat? plat = getPlatParNom(nom);
    if (plat == null) {
      throw Exception('Le plat "$nom" n\'existe pas dans le menu.');
    }
    _commande.add(plat);
    print('"${plat.nom}" ajouté à la commande.');
  }

  void supprimerDeLaCommande(String nom) {
    int index = _commande.indexWhere(
      (p) => p.nom.toLowerCase() == nom.toLowerCase(),
    );
    if (index == -1) {
      print('Le plat "$nom" n\'est pas dans la commande.');
      return;
    }
    _commande.removeAt(index);
    print('"${nom}" retiré de la commande.');
  }

  void afficherCommande() {
    if (_commande.isEmpty) {
      print('La commande est vide.');
      return;
    }
    print('\n${'─' * 55}');
    print(' VOTRE COMMANDE');
    print('${'─' * 55}');
    for (int i = 0; i < _commande.length; i++) {
      print('  ${(i + 1).toString().padLeft(2)}. ${_commande[i]}');
    }
    print('${'─' * 55}');
    print('  TOTAL : ${calculerTotal().toStringAsFixed(2)}€');
    print('${'─' * 55}\n');
  }

  double calculerTotal() {
    double total = 0;
    for (Plat p in _commande) {
      total += p.prixFinal;
    }
    return total;
  }


  void appliquerPromotion(String nom, double taux) {
    Plat? plat = getPlatParNom(nom);
    if (plat == null) {
      throw Exception('Le plat "$nom" n\'existe pas dans le menu.');
    }
    if (plat is PlatSpecial) {
      print('"${nom}" est déjà un plat spécial.');
      return;
    }

    int index = _plats.indexOf(plat);
    _plats[index] = PlatSpecial(plat.nom, plat.prix, plat.estVegetarien, taux);
    int pourcentage = (taux * 100).toInt();
    print('Promotion de $pourcentage% appliquée sur "${nom}".');
  }
}
