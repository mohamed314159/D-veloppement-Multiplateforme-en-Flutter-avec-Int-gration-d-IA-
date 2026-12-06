//(TODO)
import 'user.dart';
import 'vetement.dart';

class Globals {
  static User current = new User("0", "", "", null, "", "", "");
  static List<Vetement> liste = [];
  static List<Vetement> panier = [];
  static int indice = 0;
}
