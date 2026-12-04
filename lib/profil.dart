//(TODO)
import 'package:flutter/material.dart';

class routeProfil extends StatelessWidget {
  const routeProfil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          Text("Page de vôtre profil achat en ligne.", style: TextStyle(fontWeight: FontWeight.bold)),
          Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),
          //(TODO) remplir les textes field avec les valeurs appropriées
          TextField(
            /*value = user.login*/
          ), //(TODO) rendre impossible à modifier
          Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(/*value = user.password*/), //(TODO) rendre offusqué
          Text("Anniversaire", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            /*value = user.anniversaire*/
          ), //(TODO) date avec calendrier
          Text("Addresse", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(/*value = user.addresse*/),
          Text("Code postal", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            /*value = user.codepostal,*/
          ), //clavier acceptant que les nombres
          Text("Ville", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(/*value = user.ville*/),
          ElevatedButton(
            child: const Text('Valider'),
            onPressed: () {
              //bd
              Navigator.pushNamed(context, '/profil');
            },
          ),
          ElevatedButton(
            child: const Text('Ajouter vetement'),
            onPressed: () {
              Navigator.pushNamed(context, '/ajout');
            },
          ),
          ElevatedButton(
            child: const Text('Se déconnecter'),
            onPressed: () {
              //déconnecter l'utilisateur
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            label: 'Acheter',
            icon: Icon(Icons.burst_mode),
          ),
          BottomNavigationBarItem(
            label: 'Panier',
            icon: Icon(Icons.local_grocery_store),
          ),
          BottomNavigationBarItem(
            label: 'Profil',
            icon: Icon(Icons.bungalow_sharp),
            backgroundColor: Color(0),
          ),
        ],
        currentIndex: 2,
        selectedItemColor: Colors.amber[800],
        onTap: (index) {
          if (index == 0) {
            Navigator.pushNamed(context, '/liste');
          } else if (index == 1) {
            Navigator.pushNamed(context, '/panier');
          } else if (index == 2) {
            Navigator.pushNamed(context, '/profil');
          }
        },
      ),
    );
  }
}
