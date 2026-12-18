import 'package:shared_preferences/shared_preferences.dart';

class PreferencesService {
  static const _nameKey = 'user_name';

  Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey) ?? 'Teman Tilawati';
  }

  Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, name);
  }
}
