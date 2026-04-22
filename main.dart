import 'dart:io';
import './lib/models/plat.dart';
import './lib/models/plat_special.dart';
import './lib/services/restaurant_service.dart';

void main() {
  RestaurantService service = RestaurantService();

  // EGZNP DATA
  service.ajouterPlat(Plat('Tonmtom,', 8.50, false));
  service.ajouterPlat(Plat('Griot', 6.00, true));

  bool continuer = true;

  while (continuer) {
    _afficherMenu();

    try {
      String? saisie = stdin.readLineSync();
      int choix = int.parse(saisie ?? '0');

      switch (choix) {
        // afiche pla
        case 1:
          service.afficherTousLesPlats();
          break;

        case 2:
          stdout.write('Nom du plat : ');
          String nom = stdin.readLineSync() ?? '';

          stdout.write('Prix : ');
          double prix = double.parse(stdin.readLineSync() ?? '0');

          stdout.write('Végétarien ? (o/n) : ');
          String rep = stdin.readLineSync() ?? 'n';
          bool estVeget = rep.toLowerCase() == 'o';

          stdout.write('Appliquer une promotion ? (o/n) : ');
          String promo = stdin.readLineSync() ?? 'n';

          if (promo.toLowerCase() == 'o') {
            stdout.write('Taux de réduction (ex: 0.20 pour 20%) : ');
            double taux = double.parse(stdin.readLineSync() ?? '0');
            service.ajouterPlat(PlatSpecial(nom, prix, estVeget, taux));
          } else {
            service.ajouterPlat(Plat(nom, prix, estVeget));
          }
          break;

        case 3:
          service.afficherTousLesPlats();
          stdout.write('Nom du plat à commander : ');
          String nomCmd = stdin.readLineSync() ?? '';
          service.ajouterALaCommande(nomCmd);
          break;
        case 4:
          service.afficherCommande();
          break;
        case 5:
          _afficherMenuFiltre();
          String? choixFiltre = stdin.readLineSync();
          int filtre = int.parse(choixFiltre ?? '0');

          List<Plat> resultat = [];

          switch (filtre) {
            case 1:
              resultat = service.filtrerVegetariens();
              print('\n Plats végétariens :');
              break;
            case 2:
              resultat = service.filtrerNonVegetariens();
              print('\n Plats non-végétariens :');
              break;
            case 3:
              stdout.write('Prix minimum : ');
              double prixMin = double.parse(stdin.readLineSync() ?? '0');
              resultat = service.filtrerParPrix(prixMin);
              print(
                '\n Plats dont le prix > ${prixMin.toStringAsFixed(2)}€ :',
              );
              break;
            default:
              print(' Choix invalide.');
          }

          if (resultat.isEmpty) {
            print('  Aucun plat trouvé.');
          } else {
            for (Plat p in resultat) {
              print('  - $p');
            }
          }
          print('');
          break;

        case 6:
          double total = service.calculerTotal();
          print('\n💳 Total de la commande : ${total.toStringAsFixed(2)}€\n');
          break;
        case 7:
          service.afficherCommande();
          stdout.write('Nom du plat à supprimer : ');
          String nomSupp = stdin.readLineSync() ?? '';
          service.supprimerDeLaCommande(nomSupp);
          break;

        case 8:
          service.afficherTousLesPlats();
          stdout.write('Nom du plat : ');
          String nomPromo = stdin.readLineSync() ?? '';
          stdout.write('Taux de réduction (ex: 0.20 pour 20%) : ');
          double taux = double.parse(stdin.readLineSync() ?? '0');
          service.appliquerPromotion(nomPromo, taux);
          break;

        case 9:
          print('\n👋 Merci et à bientôt !\n');
          continuer = false;
          break;

        default:
          print('Choix invalide. Entrez un nombre entre 1 et 9.\n');
      }
    } on FormatException {
      print('Erreur de saisie : veuillez entrer un nombre valide.\n');
    } on ArgumentError catch (e) {
      print(' Erreur : $e\n');
    } catch (e) {
      print(' $e\n');
    }
  }
}

// ── Affichage du menu principal ──────────────────────────
void _afficherMenu() {

  print('        RESTAURANT — MENU PRINCIPAL      ');
  print('=========================================');
  print('1. Afficher les plats                   ');
  print('2. Ajouter un plat au menu              ');
  print('3. Ajouter un plat à la commande        ');
  print('4. Afficher la commande                 ');
  print('5. Filtrer les plats                    ');
  print('6. Calculer le total                    ');
  print('7. Supprimer un plat de la commande     ');
  print('8. Appliquer une promotion              ');
  print(' 9. Quitter                              ');
  stdout.write('Votre choix : ');
}

void _afficherMenuFiltre() {
  print('\n  1. Végétariens');
  print('  2. Non-végétariens');
  print('  3. Prix supérieur à X');
  stdout.write('  Votre choix : ');
}
