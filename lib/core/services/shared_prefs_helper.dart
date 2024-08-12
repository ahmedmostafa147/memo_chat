import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static final SharedPrefsHelper _instance = SharedPrefsHelper._internal();
  factory SharedPrefsHelper() => _instance;

  SharedPrefsHelper._internal();

  SharedPreferences? _prefs;

  Future<void> _initPrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  Future<void> saveData(String key, String value) async {
    await _initPrefs();
    _prefs!.setString(key, value);
  }

  Future<String?> getData(String key) async {
    await _initPrefs();
    return _prefs!.getString(key);
  }

  Future<void> clearData() async {
    await _initPrefs();
    _prefs!.clear();
  }
}
