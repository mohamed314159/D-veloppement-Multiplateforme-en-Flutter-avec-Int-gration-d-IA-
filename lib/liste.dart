//(TODO)
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:vetements/bd.dart';

import 'vetement.dart' as v;
import 'globals.dart';
import 'login.dart';
import 'style.dart';

class routeListe extends StatelessWidget {
  const routeListe({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //(DONE) a chaque load du site verifie si user sinon /login

    if (Globals.current.login == "") {
      return const routeLogin();
    }

    //Image.memory(decodedImage)
    return Scaffold(
      //(TODO) a chaque load de cette page mettre a jour
      // la variable vetements à partir de la bd
      // (TODO) A chaque load de cette page mettre a jour la variable
      //panier a partir de la bd a partir du user connecte
      appBar: AppBar(title: const Text("")),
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
          for (int i = 0; i < Globals.liste.length; i++) {
            img.add(base64.decode(Globals.liste[i].image));
          }
          List<String> li = [];
          for (int i = 0; i < Globals.liste.length; i++) {
            li.add(Globals.liste[i].prix.toString());
          }
          return Column(
            children: [
              Text("liste"),
              //(DONE)Boucler sur la variable gloabal vetement
              Expanded(
                child: ListView.builder(
                  itemCount: Globals.liste.length,
                  itemBuilder: (context, i) {
                    return Column(
                      children: [
                        Container(
                          height: 220,
                          padding: const EdgeInsets.all(marge),
                          decoration: BoxDecoration(
                            color: couleurVetement(i),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Image.memory(img[i]),
                        ),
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
                        const SizedBox(height: marge),
                      ],
                    );
                  },
                ),
              ),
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
