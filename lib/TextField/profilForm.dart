import 'package:flutter/widgets.dart';

class ProfilForm {
  static TextEditingController login = TextEditingController();
  static TextEditingController password = TextEditingController();
  static TextEditingController anniversaire = TextEditingController();
  static TextEditingController adresse = TextEditingController();
  static TextEditingController codePostal = TextEditingController();
  static TextEditingController ville = TextEditingController();
  static DateTime? date; // la date choisie dans le calendrier
}

// une date en texte jour/mois/annee, "" si pas de date
String texteDate(DateTime? d) {
  if (d == null) {
    return "";
  }
  return "${d.day}/${d.month}/${d.year}";
}