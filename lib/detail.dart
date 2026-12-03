//(TODO)
import 'package:flutter/material.dart';

import 'globals.dart';

class routeDetail extends StatelessWidget {
  const routeDetail({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          //(TODO) mettre les infos du vetement dans vetements
          //d'indice indice
          Text("Titre"),
          Text(Globals.liste[Globals.indice].titre),
          Text("image"),
          Text(Globals.liste[Globals.indice].image),
          //(TODO) je ne pense pas que l'image va s'afficher
          Text("Categorie"),
          Text(Globals.liste[Globals.indice].categorie),
          Text("Taille"),
          Text(Globals.liste[Globals.indice].taille),
          Text("Marque"),
          Text(Globals.liste[Globals.indice].marque),
          Text("Prix"),
          Text(Globals.liste[Globals.indice].prix as String),
          ElevatedButton(
            child: const Text('retour'),
            onPressed: () {
              Navigator.pushNamed(context, '/liste');
            },
          ),
        ],
      ),
    );
  }
}
