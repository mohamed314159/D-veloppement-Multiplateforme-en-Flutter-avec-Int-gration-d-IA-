//(TODO)
import 'package:flutter/material.dart';

// ignore: unused_import
import 'login.dart';
//import 'Globals.dart';

import 'package:flutter/services.dart';

import 'TextField/loginForm.dart';
import 'TextField/profilForm.dart';
import 'bd.dart';
import 'globals.dart';
import 'login.dart';
import 'user.dart';
import 'style.dart';

class routeProfil extends StatelessWidget {
  const routeProfil({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //(DONE) a chaque load du site verifie si user sinon /login
    if (Globals.current.login == "") {
      return const routeLogin();
    }
    //(DONE) remplir les textes field avec les valeurs appropriées
    ProfilForm.login.text = Globals.current.login;
    ProfilForm.password.text = Globals.current.password;
    ProfilForm.date = Globals.current.anniversaire;
    ProfilForm.anniversaire.text = texteDate(ProfilForm.date);
    ProfilForm.adresse.text = Globals.current.adresse;
    ProfilForm.codePostal.text = Globals.current.codePostal;
    ProfilForm.ville.text = Globals.current.ville;
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(marge),
        child: Column(
        spacing: 2,
        children: [
          Text(
            "Page de vôtre profil achat en ligne.",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Text("Login", style: TextStyle(fontWeight: FontWeight.bold)),

          TextField(
            controller: ProfilForm.login,
            readOnly: true,
          ), //(DONE) rendre impossible à modifier
          Text("Password", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: ProfilForm.password, obscureText: true),
          //(DONE) rendre offusqué
          Text("Anniversaire", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            controller: ProfilForm.anniversaire,
            readOnly: true,
            onTap: () async {
              DateTime depart = DateTime(2000);
              DateTime? ancienne = ProfilForm.date;
              if (ancienne != null) {
                depart = ancienne;
              }
              DateTime? choix = await showDatePicker(
                context: context,
                initialDate: depart,
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (choix != null) {
                ProfilForm.date = choix;
                ProfilForm.anniversaire.text = texteDate(choix);
              }
            },
          ), //(DONE) date avec calendrier
          Text("Addresse", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: ProfilForm.adresse),
          Text("Code postal", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(
            controller: ProfilForm.codePostal,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          ), //(DONE) clavier acceptant que les nombres
          Text("Ville", style: TextStyle(fontWeight: FontWeight.bold)),
          TextField(controller: ProfilForm.ville),
          ElevatedButton(
            child: const Text('Valider'),
            onPressed: () async {
              Globals.current.password = ProfilForm.password.text;
              Globals.current.anniversaire = ProfilForm.date;
              Globals.current.adresse = ProfilForm.adresse.text;
              Globals.current.codePostal = ProfilForm.codePostal.text;
              Globals.current.ville = ProfilForm.ville.text;
              await sauverUser();
              if (!context.mounted) return;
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
              Globals.current = new User("", "", "", null, "", "", "");
              Globals.panier = [];
              LoginForm.login.clear();
              LoginForm.password.clear();
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
          ),
        ],
      ),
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
