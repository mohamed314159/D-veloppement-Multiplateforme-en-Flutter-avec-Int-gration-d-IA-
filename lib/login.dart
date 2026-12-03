// (TODO)
import 'package:flutter/material.dart';
//import 'globals.dart';
class routeLogin extends StatelessWidget {
  const routeLogin({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Column(
        children: [
          //text login
          Text("Login"),
          // champs de saisie login
          TextField(),
          //text password
          Text("Password"),
          //(TODO) obfusquement de champs
          TextField(),
          ElevatedButton(
            child: const Text('login'),
            onPressed: () {
              // (TODO) verifie l'existance du user dans la bd
              // et le mettre dans Globals.current 
              //sinon affiche dans console qq chose
              
              Navigator.pushNamed(context, '/liste');
            },
          ),
        ],
      ),
    );
  }
}
