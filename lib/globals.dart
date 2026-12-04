//(TODO)
import 'user.dart';
import 'vetement.dart';

class Globals {
  //to do variable anniv vide
  static User current = new User(0, "", "", DateTime.now(), "", "", "");
  static List<Vetement> liste = [];
  static List<Vetement> panier = [];
  static int indice = 0;
}
