import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  Future<String> _getUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("username") ?? "guest";
  }

  Future<String> _key(String base) async {
    final user = await _getUser();
    return "${base}_$user";
  }

  Future<void> saveProgress(int index, int score) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setInt(await _key("currentIndex"), index);
    await prefs.setInt(await _key("score"), score);
  }

  Future<Map<String, int>> loadProgress() async {
    final prefs = await SharedPreferences.getInstance();

    return {
      "currentIndex": prefs.getInt(await _key("currentIndex")) ?? 0,
      "score": prefs.getInt(await _key("score")) ?? 0,
    };
  }

  Future<void> saveBestScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final key = await _key("bestScore");

    final currentBest = prefs.getInt(key) ?? 0;

    if (score > currentBest) {
      await prefs.setInt(key, score);
    }
  }

  Future<int> loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(await _key("bestScore")) ?? 0;
  }

  Future<void> clearProgress() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove(await _key("currentIndex"));
    await prefs.remove(await _key("score"));
  }
}
