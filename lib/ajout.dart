//(TODO)
import 'package:flutter/material.dart';

class routeAjout extends StatelessWidget {
  const routeAjout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          Text("Titre"),
          TextField(),
          Text("Image"),
          TextField(),
          //(TODO)l'utilisateur donne le path mais doit être mis en base 64
          Text("Categorie"),
          TextField(),
          Text("Taille"),
          TextField(),
          Text("Marque"),
          TextField(),
          Text("Prix"),
          TextField(), //(TODO) clavier adapté au prix

          ElevatedButton(
            child: const Text('Valider'),
            onPressed: () {
              Navigator.pushNamed(context, '/ajout');
              // (TODO) insertion du vetement dans la base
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
    );
  }
}
