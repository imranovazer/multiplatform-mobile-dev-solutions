import '../models/models.dart';
import '../services/preferences_service.dart';

/// Repository for user settings.
class SettingsRepository {
  static const String _storageKeyNotifications = 'notifications_enabled';
  static const String _storageKeyDarkMode = 'dark_mode_enabled';

  final PreferencesService _service;

  SettingsRepository(this._service);

  /// Load settings from storage, with defaults for missing values.
  UserSettings loadSettings() {
    return UserSettings(
      notificationsEnabled:
          _service.getBool(_storageKeyNotifications) ?? true,
      darkModeEnabled: _service.getBool(_storageKeyDarkMode) ?? false,
    );
  }

  /// Save settings to storage.
  Future<void> saveSettings(UserSettings settings) async {
    await _service.setBool(
        _storageKeyNotifications, settings.notificationsEnabled);
    await _service.setBool(_storageKeyDarkMode, settings.darkModeEnabled);
  }

  /// Clear all settings (for logout/withdrawal).
  Future<void> clearSettings() async {
    await _service.remove(_storageKeyNotifications);
    await _service.remove(_storageKeyDarkMode);
  }
}
