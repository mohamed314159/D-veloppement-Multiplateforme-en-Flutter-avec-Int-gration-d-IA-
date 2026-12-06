import 'package:flutter/material.dart';

import 'ajout.dart';
import 'profil.dart';
import 'detail.dart';
import 'panier.dart';
import 'login.dart';
import 'liste.dart';
import 'style.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MaterialApp(
      title: 'Named Routes',
      debugShowCheckedModeBanner: false,
      // style commun a toutes les pages (voir style.dart)
      theme: ThemeData(
        colorSchemeSeed: couleurPrincipale,
        scaffoldBackgroundColor: Colors.white,
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: couleurTexte,
          displayColor: couleurTexte,
        ),
        appBarTheme: const AppBarThemeData(
          backgroundColor: Colors.white,
          foregroundColor: couleurTexte,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
        inputDecorationTheme: InputDecorationThemeData(
          filled: true,
          fillColor: couleurChamp,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: couleurPrincipale,
            foregroundColor: Colors.white,
            minimumSize: const Size(200, 44),
            elevation: 0,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ),
      ),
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
