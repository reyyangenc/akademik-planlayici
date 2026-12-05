import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService {
  static const String temaKey = 'koyuTema';

  Future<void> temaKaydet(bool koyuTema) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(temaKey, koyuTema);
  }

  Future<bool> temaOku() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(temaKey) ?? false;
  }
}
