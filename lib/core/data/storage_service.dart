import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<Map<String, String>> getAllData() async {
    final prefs = await SharedPreferences.getInstance();
    final allKeys = prefs.getKeys();

    return {
      for (var key in allKeys) key: prefs.getString(key) ?? '',
    };
  }

  Future<void> saveMultipleData(Map<String, String> data) async {
    final prefs = await SharedPreferences.getInstance();
    for (var entry in data.entries) {
      await prefs.setString(entry.key, entry.value);
    }
  }

  Future<void> saveData(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> getData(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
}