import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static final SharedPrefsHelper _instance = SharedPrefsHelper._internal();
  factory SharedPrefsHelper() => _instance;

  SharedPrefsHelper._internal();

  final Future<SharedPreferences> _prefs = SharedPreferences.getInstance();

  Future<void> saveData(String key, String value) async {
    final prefs = await _prefs;
    prefs.setString(key, value);
  }

  Future<String?> getData(String key) async {
    final prefs = await _prefs;
    return prefs.getString(key);
  }

  Future<void> clearData() async {
    final prefs = await _prefs;
    prefs.clear();
  }
}
