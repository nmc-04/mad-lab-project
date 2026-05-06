import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants/strings.dart';

/// Clean wrapper around SharedPreferences for all local storage operations
class LocalStorageService {
  static SharedPreferences? _prefs;

  /// Initialize SharedPreferences (call once at app startup)
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ─── Coins ──────────────────────────────────────────────

  static int getCoins() {
    return _prefs?.getInt(AppStrings.keyCoins) ?? 0;
  }

  static Future<void> setCoins(int coins) async {
    await _prefs?.setInt(AppStrings.keyCoins, coins);
  }

  // ─── Auth ───────────────────────────────────────────

  static bool isLoggedIn() {
    return _prefs?.getBool('isLoggedIn') ?? false;
  }

  static Future<void> setLoggedIn(bool value) async {
    await _prefs?.setBool('isLoggedIn', value);
  }

  static String getUsername() {
    return _prefs?.getString(AppStrings.keyUsername) ?? '';
  }

  static Future<void> setUsername(String name) async {
    await _prefs?.setString(AppStrings.keyUsername, name);
  }

  static String getPassword() {
    return _prefs?.getString('password') ?? '';
  }

  static Future<void> setPassword(String password) async {
    await _prefs?.setString('password', password);
  }

  // ─── Games Played ──────────────────────────────────────

  static int getGamesPlayed() {
    return _prefs?.getInt(AppStrings.keyGamesPlayed) ?? 0;
  }

  static Future<void> incrementGamesPlayed() async {
    final current = getGamesPlayed();
    await _prefs?.setInt(AppStrings.keyGamesPlayed, current + 1);
  }

  // ─── High Scores ───────────────────────────────────────

  static int getHighScore(String gameId) {
    return _prefs?.getInt('${AppStrings.keyHighScorePrefix}$gameId') ?? 0;
  }

  static Future<void> setHighScore(String gameId, int score) async {
    final current = getHighScore(gameId);
    if (score > current) {
      await _prefs?.setInt('${AppStrings.keyHighScorePrefix}$gameId', score);
    }
  }

  // ─── Settings ───────────────────────────────────────────

  static bool getSoundEnabled() {
    return _prefs?.getBool(AppStrings.keySound) ?? true;
  }

  static Future<void> setSoundEnabled(bool enabled) async {
    await _prefs?.setBool(AppStrings.keySound, enabled);
  }

  static bool getDarkMode() {
    return _prefs?.getBool(AppStrings.keyDarkMode) ?? true;
  }

  static Future<void> setDarkMode(bool enabled) async {
    await _prefs?.setBool(AppStrings.keyDarkMode, enabled);
  }
}
