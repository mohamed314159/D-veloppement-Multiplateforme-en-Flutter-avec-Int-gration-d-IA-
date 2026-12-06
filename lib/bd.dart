import 'package:cloud_firestore/cloud_firestore.dart';

import 'globals.dart';
import 'user.dart';
import 'vetement.dart';

FirebaseFirestore bd = FirebaseFirestore.instance;

Future<bool> verifierUser(String login, String password) async {
  var resultat = await bd
      .collection('users')
      .where('login', isEqualTo: login)
      .where('password', isEqualTo: password)
      .get();
  if (resultat.docs.isEmpty) {
    return false;
  }
  Map<String, dynamic> d = resultat.docs[0].data();
  DateTime? anniversaire;
  if (d['anniversaire'] != null) {
    anniversaire = (d['anniversaire'] as Timestamp).toDate();
  }
  Globals.current = new User(
    resultat.docs[0].id,
    d['login'],
    d['password'],
    anniversaire,
    d['adresse'],
    d['codePostal'],
    d['ville'],
  );
  return true;
}

Future<void> chargerVetements() async {
  var resultat = await bd.collection('vetements').get();
  Globals.liste = [];
  for (int i = 0; i < resultat.docs.length; i++) {
    Map<String, dynamic> d = resultat.docs[i].data();
    Globals.liste.add(
      new Vetement(
        resultat.docs[i].id,
        d['image'],
        d['titre'],
        d['categorie'],
        d['taille'],
        d['marque'],
        d['prix'].toDouble(),
      ),
    );
  }
}

Future<void> chargerPanier() async {
  var doc = await bd.collection('users').doc(Globals.current.id).get();
  Map<String, dynamic>? d = doc.data();
  List ids = [];
  if (d != null && d['panier'] != null) {
    ids = d['panier'];
  }
  Globals.panier = [];
  for (int i = 0; i < ids.length; i++) {
    for (int j = 0; j < Globals.liste.length; j++) {
      if (Globals.liste[j].id == ids[i]) {
        Globals.panier.add(Globals.liste[j]);
      }
    }
  }
}

Future<void> chargerTout() async {
  await chargerVetements();
  await chargerPanier();
}

Future<void> sauverPanier() async {
  List<String> ids = [];
  for (int i = 0; i < Globals.panier.length; i++) {
    ids.add(Globals.panier[i].id);
  }
  await bd.collection('users').doc(Globals.current.id).update({'panier': ids});
}

// sauvegarde le profil du user connecte
Future<void> sauverUser() async {
  await bd.collection('users').doc(Globals.current.id).update({
    'password': Globals.current.password,
    'anniversaire': Globals.current.anniversaire,
    'adresse': Globals.current.adresse,
    'codePostal': Globals.current.codePostal,
    'ville': Globals.current.ville,
  });
}

// insere un vetement
Future<void> ajouterVetement(Vetement v) async {
  await bd.collection('vetements').add({
    'image': v.image,
    'titre': v.titre,
    'categorie': v.categorie,
    'taille': v.taille,
    'marque': v.marque,
    'prix': v.prix,
  });
}
