//(TODO)
import 'package:flutter/material.dart';

class routeAjout extends StatelessWidget {
  const routeAjout({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
  

    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      //(TODO) a chaque load mettre le panier a jour depuis la bd
      //(TODO) a chaque load mettre les vetements a jour depuis la bd
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          Text("Titre", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(),
          Text("Image", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(),
          //(TODO)l'utilisateur donne le path mais doit être mis en base 64
          Text("Categorie", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(),
          Text("Taille", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(),
          Text("Marque", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(),
          Text("Prix", style: TextStyle(fontWeight: FontWeight.bold)),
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
