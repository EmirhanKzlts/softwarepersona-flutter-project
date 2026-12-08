import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  Future<void> saveData(String name, String surname) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("ls_name", name);
    await prefs.setString("ls_surname", surname);
  }

  Future<String> getData() async {
    final prefs = await SharedPreferences.getInstance();

    String name = prefs.getString("ls_name") ?? "";
    String surname = prefs.getString("ls_surname") ?? "";

    return "$name $surname";
  }

  Future<void> clearData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove("ls_name");
    await prefs.remove("ls_surname");
  }
}
