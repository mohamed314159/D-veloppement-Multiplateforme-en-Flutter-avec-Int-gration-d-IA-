//(TODO)
import 'package:flutter/material.dart';

import 'dart:convert';
import 'dart:typed_data';

import 'globals.dart';

class routePanier extends StatelessWidget {
  const routePanier({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List<Uint8List> img = [];
    for (int i = 0; i < Globals.panier.length; i++) {
      img.add(base64.decode(Globals.panier[i].image));
    }
    List<String> li = [];
    for (int i = 0; i < Globals.panier.length; i++) {
      li.add(Globals.panier[i].prix.toString());
    }
    double total = 0;
    for (int i = 0; i < Globals.panier.length; i++) {
      total += Globals.panier[i].prix;
    }
    String totals = total.toString();
    return Scaffold(
      //(TODO) a chaque load du site verifie si user sinon /login
      //(TODO) a chaque load mettre le panier a jour depuis la bd
      //(TODO) a chaque load mettre les vetements a jour depuis la bd
      appBar: AppBar(
        title: const Text(
          "Vôtre panier",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: Globals.panier.length,
              itemBuilder: (context, i) {
                return Column(
                  children: [
                    Image.memory(img[i]),
                    //Text(Globals.liste[i].image),
                    if (Globals.panier[i].id != 0)
                      Text(Globals.panier[i].titre),
                    if (Globals.panier[i].id != 0)
                      Text(Globals.panier[i].taille),
                    if (Globals.panier[i].id != 0) Text(li[i]),
                    if (Globals.panier[i].id != 0)
                      ElevatedButton(
                        child: const Text('X'),
                        onPressed: () {
                          Globals.panier.remove(Globals.panier[i]);
                          Navigator.pushNamed(context, '/panier');
                        },
                      ),
                  ],
                );
              },
            ),
          ),
          Text(
            "Total de tout les vêtements du panier :",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text(totals),
        ],
      ),
      //(TODO) AFFICHER LE TOTAL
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
        currentIndex: 1,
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
