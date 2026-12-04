//(TODO)
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import 'vetement.dart' as v;
import 'globals.dart';

class routeListe extends StatelessWidget {
  const routeListe({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    List<Uint8List> img = [];
    for (int i = 0; i < Globals.liste.length; i++) {
      img.add(base64.decode(Globals.liste[i].image));
    }
    List<String> li = [];
    for (int i = 0; i < Globals.liste.length; i++) {
      li.add(Globals.liste[i].prix.toString());
    }
    //Image.memory(decodedImage)
    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      //(TODO) a chaque load de cette page mettre a jour
      // la variable vetements à partir de la bd
      // (TODO) A chaque load de cette page mettre a jour la variable
      //panier a partir de la bd a partir du user connecte
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          Text("liste"),
          //(DONE)Boucler sur la variable gloabal vetement
          Expanded(
            child: ListView.builder(
              itemCount: Globals.liste.length,
              itemBuilder: (context, i) {
                /*return ListView(
                children: <Widget>[
                  ListTile(title: Image.memory(img[i])),
                  //ListTile(title: Text(Globals.liste[i].image)),
                  ListTile(title: Text(Globals.liste[i].titre)),
                  ListTile(title: Text(Globals.liste[i].taille)),
                  ListTile(title: Text(Globals.liste[i].prix as String)),
                  ListTile(
                    title: ElevatedButton(
                      child: const Text('Detail'),
                      onPressed: () {
                        Globals.indice = i;
                        Navigator.pushNamed(context, '/detail');
                      },
                    ),
                  ),
                ],
              );*/
                return Column(
                  children: [
                    Image.memory(img[i]),
                    //Text(Globals.liste[i].image),
                    Text(Globals.liste[i].titre),
                    Text(Globals.liste[i].taille),
                    Text(li[i]),
                    ElevatedButton(
                      child: const Text('Detail'),
                      onPressed: () {
                        Globals.indice = i;
                        Navigator.pushNamed(context, '/detail');
                      },
                    ),
                  ],
                );
              },
            ),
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
          ),
        ],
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
