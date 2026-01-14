import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/theme.dart';
import 'screens/home_screen.dart';
import 'services/preferences_service.dart';
import 'repositories/settings_repository.dart';
import 'view_models/settings_view_model.dart';

/// Entry point of the Study Companion application.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final sharedPreferences = await SharedPreferences.getInstance();
  final preferencesService = PreferencesService(sharedPreferences);
  final settingsRepository = SettingsRepository(preferencesService);

  runApp(
    ChangeNotifierProvider(
      create: (_) => SettingsViewModel(settingsRepository),
      child: const StudyCompanionApp(),
    ),
  );
}

/// The root widget of our application.
///
/// This widget configures:
/// - MaterialApp (the foundation for Material Design apps)
/// - App theme (colors, typography)
/// - Initial route (which screen shows first)
class StudyCompanionApp extends StatelessWidget {
  const StudyCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title shown in task switcher
      title: 'Study Companion',

      // Hide the debug banner in top-right corner
      debugShowCheckedModeBanner: false,

      // Apply our custom healthcare theme
      theme: AppTheme.lightTheme,

      // Set HomeScreen as the initial screen
      home: const HomeScreen(),
    );
  }
}
