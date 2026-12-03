import 'dart:math';

class Dictionnaire {
  final List<String> _mots;
  final Random _random = Random();

  // Liste optionnelle : si on n'en donne pas, on utilise celle par défaut
  Dictionnaire([List<String>? mots])
      : _mots = mots ??
            [
              'programmation',
              'ordinateur',
              'algorithme',
              'clavier',
              'variable',
              'fonction',
              'application',
              'internet',
              'Exercice'
            ];

  // Tire un indice au hasard et retourne le mot correspondant
  String motAleatoire() => _mots[_random.nextInt(_mots.length)];
}