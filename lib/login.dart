// (TODO)
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:vetements/bd.dart';

import 'bd.dart';
import 'TextField/loginForm.dart';
import 'globals.dart';
import 'user.dart';
import 'vetement.dart' as v;
import 'style.dart';

class routeLogin extends StatelessWidget {
  const routeLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    /*
    Globals.panier.add(
      new v.Vetement(
        "0",
        "R0lGODlhAQABAIEAAAAAAAAAAAAAAAAAACH5BAEAAAAALAAAAAABAAEAAAgEAAEEBAA7",
        "a",
        "b",
        "c",
        "",
        0,
      ),
    );
    Globals.liste.add(
      new v.Vetement(
        "1",
        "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",
        "blanche",
        "survette",
        "M",
        "Skatetour",
        9.99,
      ),
    );
    */
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(marge),
        child: Column(
        spacing: 6,
        children: [
          //text login
          Text("Login"),
          // champs de saisie login
          TextField(controller: LoginForm.login),
          //text password
          Text("Password"),
          //(DONE) obfusquement de champs
          TextField(controller: LoginForm.password, obscureText: true),
          ElevatedButton(
            child: const Text('login'),
            onPressed: () async {
              bool existe = await verifierUser(
                LoginForm.login.text,
                LoginForm.password.text,
              );
              if (!existe) {
                print("utilisateur inconnu");
                return;
              }
              if (!context.mounted) return;
              Navigator.pushNamed(context, '/liste');
            },
          ),
        ],
      ),
      ),
    );
  }
}
