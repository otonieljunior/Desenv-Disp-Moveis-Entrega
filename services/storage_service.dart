import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/task.dart';

class StorageService {
  static late SharedPreferences _prefs;
  static const _keyTasks = 'tasks_v1';
  static Future init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // salva todas as listas
  static Future saveAll(List<Task> tasks) async {
    final jsonList = tasks.map((t) => json.encode(t.toMap())).toList();
    await _prefs.setStringList(_keyTasks, jsonList);
  }

  static List<Task> loadAll() {
    final list = _prefs.getStringList(_keyTasks) ?? [];
    return list.map((s) => Task.fromMap(json.decode(s))).toList();
  }
}
