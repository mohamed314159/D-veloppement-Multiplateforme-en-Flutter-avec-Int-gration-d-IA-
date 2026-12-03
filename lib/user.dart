import 'package:flutter/widgets.dart';

class User {
  int id;
  String login;
  String password; //?
  // ignore: non_constant_identifier_names
  DateTime anniversaire;
  String adresse;
  String codePostal;
  String ville;
  new(this.id, this.login, this.password, this.anniversaire, this.adresse, this.codePostal, this.ville);
}


