import 'package:get/get.dart';
import '../models/user.dart';

class AuthController extends GetxController {
  final Rxn<User> currentUser = Rxn<User>();
  final Map<String, String> _credentials = {
    'alice': '1234',
    'bob': '1234',
    'carol': '1234',
  };
  final Map<String, String> _names = {
    'alice': 'Alice',
    'bob': 'Bob',
    'carol': 'Carol',
  };
  Future<bool> login(String username, String password) async {
    final expected = _credentials[username];
    if (expected != null && expected == password) {
      currentUser.value = User(username: username, name: _names[username]!);
      return true;
    }
    return false;
  }

  void logout() {
    currentUser.value = null;
  }
}
