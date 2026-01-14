import 'package:flutter/foundation.dart';
import '../models/models.dart';
import '../repositories/settings_repository.dart';

/// ViewModel for Settings screen.
class SettingsViewModel extends ChangeNotifier {
  final SettingsRepository _repository;

  UserSettings _currentSettings = UserSettings.defaults;
  final StudyInfo _studyInfo = StudyInfo.createDemo();
  bool _isLoading = true;

  SettingsViewModel(this._repository) {
    _initializeSettings();
  }

  UserSettings get settings => _currentSettings;
  StudyInfo get studyInfo => _studyInfo;
  bool get isLoading => _isLoading;
  bool get notificationsEnabled => _currentSettings.notificationsEnabled;
  bool get darkModeEnabled => _currentSettings.darkModeEnabled;

  Future<void> _initializeSettings() async {
    _currentSettings = _repository.loadSettings();
    _isLoading = false;
    notifyListeners();
  }

  /// Toggle the notifications setting.
  Future<void> updateNotificationsSetting(bool enabled) async {
    _currentSettings = _currentSettings.copyWith(
      notificationsEnabled: enabled,
    );
    notifyListeners();
    await _repository.saveSettings(_currentSettings);
  }

  /// Toggle the dark mode setting.
  Future<void> updateDarkModeSetting(bool enabled) async {
    _currentSettings = _currentSettings.copyWith(
      darkModeEnabled: enabled,
    );
    notifyListeners();
    await _repository.saveSettings(_currentSettings);
  }

  /// Clear all settings (for withdrawal flow).
  Future<void> resetAllSettings() async {
    await _repository.clearSettings();
    _currentSettings = UserSettings.defaults;
    notifyListeners();
  }
}
