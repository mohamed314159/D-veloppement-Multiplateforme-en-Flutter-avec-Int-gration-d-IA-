//(TODO)
import 'package:flutter/material.dart';
import 'package:vetements/bd.dart';

import 'dart:convert';
import 'dart:typed_data';

// ignore: unused_import
import 'login.dart';
import 'globals.dart';
import 'style.dart';

class routePanier extends StatelessWidget {
  const routePanier({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //(DONE) a chaque load du site verifie si user sinon /login
    if (Globals.current.login == "") {
      return const routeLogin();
    }
    return Scaffold(
      //(TODO) a chaque load mettre le panier a jour depuis la bd
      //(TODO) a chaque load mettre les vetements a jour depuis la bd
      appBar: AppBar(
        title: const Text(
          "Vôtre panier",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder(
        future: chargerTout(),
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return Text("chargement...");
          }
          if (snapshot.hasError) {
            return Text("erreur : ${snapshot.error}");
          }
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
          String totals = total.toStringAsFixed(2);
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: Globals.panier.length,
                  itemBuilder: (context, i) {
                    return Column(
                      children: [
                        Container(
                          height: 160,
                          margin: const EdgeInsets.only(top: marge),
                          padding: const EdgeInsets.all(marge),
                          decoration: BoxDecoration(
                            color: couleurVetement(i),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Image.memory(img[i]),
                        ),
                        //Text(Globals.liste[i].image),
                        if (Globals.panier[i].id != 0)
                          Text(Globals.panier[i].titre),
                        if (Globals.panier[i].id != 0)
                          Text(Globals.panier[i].taille),
                        if (Globals.panier[i].id != 0) Text(li[i]),
                        if (Globals.panier[i].id != 0)
                          ElevatedButton(
                            child: const Text('X'),
                            onPressed: () async {
                            Globals.panier.remove(Globals.panier[i]);
                            await sauverPanier();
                            if (!context.mounted) return;
                            Navigator.pushNamed(context, '/panier');
                          },
                          ),
                      ],
                    );
                  },
                ),
              ),
              //(DONE) AFFICHER LE TOTAL
              Text(
                "Total de tout les vêtements du panier :",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(totals, style: const TextStyle(fontSize: 22)),
              const SizedBox(height: marge),
            ],
          );
        },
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
        currentIndex: 1,
        selectedItemColor: couleurPrincipale,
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
