

* Rôle de l'IA : explications, questions et indices.
* Code : aucun ajouté par l'IA dans le projet.
* Notions expliquées : widgets (`Scaffold`, `Column`, `ListTile`), routes nommées, `BottomNavigationBar`, classes Dart, `static`, `ListView.builder`.
* Choix : Firestore pour la base de données, Base64 pour les images.
* Débogage guidé : import avec deux casses, `RangeError` sur une liste vide, hauteur infinie des `ListView`, `as String` sur un `double`, doublons créés dans `build`. Dans `liste.dart`, 4 erreurs ont été trouvées :
  1. `img[i] = ...` sur une liste vide → `RangeError` ;
  2. `ListView.builder` placé directement dans une `Column` → hauteur infinie ;
  3. `ListView` retourné par `itemBuilder` (une liste dans une liste) → hauteur infinie ;
  4. `prix as String` → `as` ne convertit pas un `double` en texte.
* Git : commandes de base (`init`, `add`, `commit`, `push`, `remote`).
* Erreurs de l'IA, corrigées : retrait de `material_ui` et proposition de `sqflite`.
* Documentation proposée :
  - docs.flutter.dev : `ListView.builder` (listes longues), passage de données vers la page détail, hauteur infinie et débordement (erreurs courantes), contraintes de taille ;
  - api.flutter.dev : paramètres de `ListView`, `ListTile` et `Expanded` ;
  - dart.dev : boucles `for` et `for-in`.
  * aide dans la rédaction du bilan
  
  
  commit moyenne utilisation;
  
  guide HTML étape par étape pour compléter les TODO (`lib/etapes_todo.html`), avec le code et l'explication de chaque choix.
j'ai suivi le etape_todo.html généré par claude en suivant mes commentaires 'todo' mis dans le tchat
