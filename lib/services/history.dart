import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/analysis.dart';

class HistoryService {
  static const _key = 'analysis_history';
  Future<List<Analysis>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? []).map((s) => Analysis.fromJson(jsonDecode(s) as Map<String, dynamic>)).toList();
  }
  Future<void> add(Analysis analysis) async {
    final prefs = await SharedPreferences.getInstance();
    final rows = prefs.getStringList(_key) ?? [];
    await prefs.setStringList(_key, [jsonEncode(analysis.toJson()), ...rows]);
  }
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
