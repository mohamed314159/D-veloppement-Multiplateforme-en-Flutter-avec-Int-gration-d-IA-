import 'package:flutter/material.dart';

// Style inspire du projet "E-commerce App UI" de The Flutter Way :
// https://github.com/abuanwar072/E-commerce-App-UI-Flutter
// fond blanc, texte gris, une couleur de fond par vetement,
// coins arrondis et boutons en majuscules.

const Color couleurTexte = Color(0xFF535353);
const Color couleurTexteClair = Color(0xFFACACAC);
const Color couleurPrincipale = Color(0xFF3D82AE);
const Color couleurChamp = Color(0xFFF5F6F9);
const double marge = 20.0;

// une couleur de fond par vetement, choisie selon sa position
const List<Color> couleursVetements = [
  Color(0xFF3D82AE),
  Color(0xFFD3A984),
  Color(0xFF989493),
  Color(0xFFE6B398),
  Color(0xFFFB7883),
  Color(0xFFAEAEAE),
];

Color couleurVetement(int i) {
  return couleursVetements[i % couleursVetements.length];
}
