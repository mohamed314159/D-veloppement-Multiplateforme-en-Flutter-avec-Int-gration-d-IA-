//(TODO)
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:vetements/bd.dart';

// ignore: unused_import
import 'login.dart';
import 'globals.dart';
import 'style.dart';

class routeDetail extends StatelessWidget {
  const routeDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //(DONE) a chaque load du site verifie si user sinon /login
    if (Globals.current.login == "") {
      return const routeLogin();
    }
    Uint8List img = base64Decode(Globals.liste[Globals.indice].image);
    String li = Globals.liste[Globals.indice].prix.toString();
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Center(
        child: SingleChildScrollView(
        child: Column(
        spacing: 4,
        children: [
          Text("Titre:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(Globals.liste[Globals.indice].titre),
          Text("Image:", style: TextStyle(fontWeight: FontWeight.bold)),
          Container(
            height: 250,
            padding: const EdgeInsets.all(marge),
            decoration: BoxDecoration(
              color: couleurVetement(Globals.indice),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.memory(img),
          ),
          //Text(Globals.liste[Globals.indice].image),
          //(DONE) je ne pense pas que l'image va s'afficher
          Text("Categorie:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(Globals.liste[Globals.indice].categorie),
          Text("Taille:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(Globals.liste[Globals.indice].taille),
          Text("Marque:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(Globals.liste[Globals.indice].marque),
          Text("Prix:", style: TextStyle(fontWeight: FontWeight.bold)),
          Text(li),
          ElevatedButton(
            child: const Text('Ajouter au panier'),
            onPressed: () {
              Globals.panier.add(Globals.liste[Globals.indice]);
              //(DONE) Sauvegarder immediatement le panier dans la bd
            },
          ),
          ElevatedButton(
            child: const Text('retour'),
            onPressed: () async {
              Globals.panier.add(Globals.liste[Globals.indice]);
              await sauverPanier();
              Navigator.pushNamed(context, '/liste');
            },
          ),
        ],
      ),
      ),
      ),
    );
  }
}
