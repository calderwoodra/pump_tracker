/// Application settings that can be configured by the user.
class AppSettings {
  final bool darkMode;
  final bool notificationsEnabled;

  const AppSettings({
    this.darkMode = false,
    this.notificationsEnabled = true,
  });

  /// Default settings values.
  static const AppSettings defaults = AppSettings();

  /// Create a copy with modified values.
  AppSettings copyWith({
    bool? darkMode,
    bool? notificationsEnabled,
  }) {
    return AppSettings(
      darkMode: darkMode ?? this.darkMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AppSettings) return false;
    return darkMode == other.darkMode &&
        notificationsEnabled == other.notificationsEnabled;
  }

  @override
  int get hashCode => Object.hash(darkMode, notificationsEnabled);
}
