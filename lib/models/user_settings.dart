/// Model representing user preferences and settings.
class UserSettings {
  final bool notificationsEnabled;
  final bool darkModeEnabled;

  const UserSettings({
    this.notificationsEnabled = true,
    this.darkModeEnabled = false,
  });

  /// Creates a copy of this settings object with the given fields replaced.
  UserSettings copyWith({
    bool? notificationsEnabled,
    bool? darkModeEnabled,
  }) {
    return UserSettings(
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      darkModeEnabled: darkModeEnabled ?? this.darkModeEnabled,
    );
  }

  /// Default settings for new users.
  static const UserSettings defaults = UserSettings();

  @override
  String toString() {
    return 'UserSettings(notifications: $notificationsEnabled, darkMode: $darkModeEnabled)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserSettings &&
        other.notificationsEnabled == notificationsEnabled &&
        other.darkModeEnabled == darkModeEnabled;
  }

  @override
  int get hashCode => notificationsEnabled.hashCode ^ darkModeEnabled.hashCode;
}
