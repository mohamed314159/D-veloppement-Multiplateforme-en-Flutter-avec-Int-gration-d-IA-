//(TODO)
import 'package:flutter/material.dart';

// ignore: unused_import
import 'login.dart';
import 'globals.dart';

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'TextField/ajoutForm.dart';
import 'bd.dart';
import 'login.dart';
import 'vetement.dart';
import 'style.dart';

class routeAjout extends StatelessWidget {
  const routeAjout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //(DONE) a chaque load du site verifie si user sinon /login
    if (Globals.current.login == "") {
      return const routeLogin();
    }
    //(DONE) a chaque load mettre le panier a jour depuis la bd
    //(DONE) a chaque load mettre les vetements a jour depuis la bd
    chargerTout();

    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(marge),
        child: Column(
        spacing: 6,
        children: [
          Text("Titre", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: AjoutForm.titre),
          Text("Image", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: AjoutForm.image),
          Text("Categorie", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: AjoutForm.categorie),
          Text("Taille", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: AjoutForm.taille),
          Text("Marque", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: AjoutForm.marque),
          Text("Prix", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            controller: AjoutForm.prix,
            keyboardType: TextInputType.numberWithOptions(decimal: true),
          ), //(DONE) clavier adapté au prix

          ElevatedButton(
            child: const Text('Valider'),
            //(DONE)l'utilisateur donne le path mais doit être mis en base 64
            onPressed: () async {
              double? prix = double.tryParse(AjoutForm.prix.text);
              if (prix == null) {
                print("prix invalide");
                return;
              }
              File fichier = File(AjoutForm.image.text);
              if (!fichier.existsSync()) {
                print("image introuvable");
                return;
              }
              Uint8List octets = await fichier.readAsBytes();
              String image = base64Encode(octets);
              await ajouterVetement(
                new Vetement(
                  "",
                  image,
                  AjoutForm.titre.text,
                  AjoutForm.categorie.text,
                  AjoutForm.taille.text,
                  AjoutForm.marque.text,
                  prix,
                ),
              );
              AjoutForm.titre.clear();
              AjoutForm.image.clear();
              AjoutForm.categorie.clear();
              AjoutForm.taille.clear();
              AjoutForm.marque.clear();
              AjoutForm.prix.clear();
              if (!context.mounted) return;
              Navigator.pushNamed(context, '/ajout');
            },
          ),
          ElevatedButton(
            child: const Text('retour'),
            onPressed: () {
              Navigator.pushNamed(context, '/profil');
            },
          ),
        ],
      ),
      ),
    );
  }
}
