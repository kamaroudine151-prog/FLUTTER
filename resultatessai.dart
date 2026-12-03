// Partie 3 : enum ResultatEssai + classe Partie 

import 'dictionnaire.dart';
import 'motsecret.dart';

// Les 4 issues possibles quand on propose une lettre
enum ResultatEssai {
  bonne, // la lettre est dans le mot
  mauvaise, // la lettre n'est pas dans le mot (une erreur de plus)
  dejaJouee, // la lettre a deja ete proposee (pas de penalite)
  invalide, // la saisie n'est pas une lettre unique de A a Z
}

// Classe Partie : applique les regles du jeu du pendu
class Partie {
  // Nombre d'erreurs autorisees avant la defaite
  static const int maxErreurs = 6;

  // Attributs prives
  final MotSecret _motSecret;
  final Set<String> _lettresJouees = {};
  int _erreurs = 0;

  // Le Dictionnaire est donne de l'exterieur (injection de dependance)
  // On lui demande un mot au hasard et on cree le MotSecret
  Partie(Dictionnaire dictionnaire)
      : _motSecret = MotSecret(dictionnaire.motAleatoire());

  // Getters : l'interface peut lire, mais pas modifier
  int get erreurs => _erreurs;
  int get erreursRestantes => maxErreurs - _erreurs;

  String get affichageMot => _motSecret.affichage;
  String get solution => _motSecret.motComplet;

  // Lettres jouees, triees par ordre alphabetique
  List<String> get lettresJouees => _lettresJouees.toList()..sort();

  bool get gagne => _motSecret.estTrouver;
  bool get perdu => _erreurs >= maxErreurs;
  bool get terminee => gagne || perdu;

  // Methode principale : le joueur propose une lettre
  ResultatEssai proposer(String saisie) {
    // 1. Validation : une seule lettre de A a Z
    if (!RegExp(r'^[A-Za-z]$').hasMatch(saisie)) {
      return ResultatEssai.invalide;
    }

    // 2. Normalisation : on passe en majuscule
    final lettre = saisie.toUpperCase();

    // 3. Doublon : deja jouee ? sinon on l'ajoute
    if (_lettresJouees.contains(lettre)) {
      return ResultatEssai.dejaJouee;
    }
    _lettresJouees.add(lettre);

    // 4. Verification : on demande a MotSecret de reveler la lettre
    if (_motSecret.relever(lettre)) {
      return ResultatEssai.bonne;
    }
    _erreurs++;
    return ResultatEssai.mauvaise;
  }
}