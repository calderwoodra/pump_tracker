import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/app_settings.dart';

/// Provider for managing application settings with persistence.
class SettingsProvider extends ChangeNotifier {
  static const _keyDarkMode = 'dark_mode';
  static const _keyNotifications = 'notifications_enabled';

  AppSettings _settings = AppSettings.defaults;
  late SharedPreferences _prefs;
  bool _initialized = false;

  AppSettings get settings => _settings;
  bool get initialized => _initialized;

  // Convenience getters
  bool get darkMode => _settings.darkMode;
  bool get notificationsEnabled => _settings.notificationsEnabled;

  /// Initialize the provider by loading saved settings.
  Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();
    await _loadSettings();
    _initialized = true;
    notifyListeners();
  }

  Future<void> _loadSettings() async {
    final darkMode = _prefs.getBool(_keyDarkMode) ?? AppSettings.defaults.darkMode;
    final notifications = _prefs.getBool(_keyNotifications) ?? AppSettings.defaults.notificationsEnabled;

    _settings = AppSettings(
      darkMode: darkMode,
      notificationsEnabled: notifications,
    );
  }

  Future<void> _saveSettings() async {
    await _prefs.setBool(_keyDarkMode, _settings.darkMode);
    await _prefs.setBool(_keyNotifications, _settings.notificationsEnabled);
  }

  /// Toggle dark mode.
  Future<void> setDarkMode(bool value) async {
    _settings = _settings.copyWith(darkMode: value);
    await _saveSettings();
    notifyListeners();
  }

  /// Toggle notifications.
  Future<void> setNotificationsEnabled(bool value) async {
    _settings = _settings.copyWith(notificationsEnabled: value);
    await _saveSettings();
    notifyListeners();
  }

  /// Reset all settings to defaults.
  Future<void> resetToDefaults() async {
    _settings = AppSettings.defaults;
    await _saveSettings();
    notifyListeners();
  }
}
