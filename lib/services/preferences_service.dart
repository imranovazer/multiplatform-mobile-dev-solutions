import 'package:shared_preferences/shared_preferences.dart';

/// Stateless wrapper around SharedPreferences.
class PreferencesService {
  final SharedPreferences _prefs;

  PreferencesService(this._prefs);

  bool? getBool(String key) => _prefs.getBool(key);

  Future<bool> setBool(String key, bool value) => _prefs.setBool(key, value);

  Future<bool> remove(String key) => _prefs.remove(key);

  Future<bool> clear() => _prefs.clear();
}
