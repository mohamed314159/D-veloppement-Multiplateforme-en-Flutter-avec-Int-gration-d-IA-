import 'package:flutter/material.dart';

import 'ajout.dart';
import 'profil.dart';
import 'detail.dart';
import 'panier.dart';
import 'login.dart';
import 'liste.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      title: 'Named Routes',
      initialRoute: '/login',
      routes: {
        '/login': (context) => const routeLogin(),
        '/liste': (context) => const routeListe(),
        '/panier': (context) => const routePanier(),
        '/detail': (context) => const routeDetail(),
        '/profil': (context) => const routeProfil(),
        '/ajout': (context) => const routeAjout(),
      },
    ),
  );
}
