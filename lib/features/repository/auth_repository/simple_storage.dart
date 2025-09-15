import 'package:shared_preferences/shared_preferences.dart';

abstract class StorageInterface {
  Future<String?> read({required String key});
  Future<void> write({required String key, required String value});
  Future<void> delete({required String key});
  Future<void> clear();
}

class WebStorage implements StorageInterface {
  final SharedPreferences prefs;

  WebStorage({required this.prefs});
  @override
  Future<void> clear() async {
    await prefs.clear();
  }

  @override
  Future<void> delete({required String key}) async {
    await prefs.remove(key);
  }

  @override
  Future<String?> read({required String key}) async {
    return prefs.getString(key);
  }

  @override
  Future<void> write({required String key, required String value}) async {
    await prefs.setString(key, value);
  }
}
