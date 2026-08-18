import 'package:lingo_keep/core/constants/my_constants.dart';
import 'package:lingo_keep/core/utils/local_storage.dart';

class AuthStorage {
  static const AuthStorage _i = AuthStorage._internal();
  const AuthStorage._internal();
  factory AuthStorage() => _i;

  static String token = '';

  static Future<void> saveData({required String newToken}) async {
    await LocalStorage.saveData(key: MyConstants.token, value: newToken);
    token = newToken;
  }

  static Future<void> deleteData() async {
    await LocalStorage.deleteData(key: MyConstants.token);
    token = '';
  }

  static void loadData() {
    token = LocalStorage.readData(key: MyConstants.token) ?? '';
  }

  static bool isLogin() {
    return token.isNotEmpty;
  }
}
