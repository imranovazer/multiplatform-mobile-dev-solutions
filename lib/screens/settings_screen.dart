import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../view_models/settings_view_model.dart';

/// Settings screen for the Study Companion app.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: Consumer<SettingsViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return _buildSettingsContent(context, viewModel);
        },
      ),
    );
  }

  Widget _buildSettingsContent(
      BuildContext context, SettingsViewModel viewModel) {
    final studyInfo = viewModel.studyInfo;

    return ListView(
      children: [
        _buildSectionHeader(context, 'Study Information'),
        _buildInfoTile(
          context,
          title: 'Study Name',
          value: studyInfo.studyName,
          icon: Icons.science,
        ),
        _buildInfoTile(
          context,
          title: 'Participant ID',
          value: studyInfo.participantId,
          icon: Icons.badge,
        ),
        _buildInfoTile(
          context,
          title: 'Enrolled Since',
          value: studyInfo.formattedEnrollmentDate,
          icon: Icons.calendar_today,
        ),

        const Divider(),

        _buildSectionHeader(context, 'Preferences'),
        SwitchListTile(
          title: const Text('Enable Reminders'),
          subtitle: const Text('Get reminded to complete check-ins'),
          value: viewModel.notificationsEnabled,
          onChanged: (value) {
            viewModel.updateNotificationsSetting(value);
          },
        ),
        SwitchListTile(
          title: const Text('Dark Mode'),
          subtitle: const Text('Use dark theme'),
          value: viewModel.darkModeEnabled,
          onChanged: (value) {
            viewModel.updateDarkModeSetting(value);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Theme preference saved!'),
              ),
            );
          },
        ),

        const Divider(),

        _buildSectionHeader(context, 'About'),
        _buildInfoTile(
          context,
          title: 'App Version',
          value: studyInfo.appVersion,
          icon: Icons.info_outline,
        ),
        _buildNavigationTile(
          context,
          title: 'Licenses',
          icon: Icons.description,
          onTap: () {
            showLicensePage(
              context: context,
              applicationName: 'Study Companion',
              applicationVersion: studyInfo.appVersion,
            );
          },
        ),

        const Divider(),

        _buildSectionHeader(context, 'Account'),
        ListTile(
          title: Text(
            'Withdraw from Study',
            style: TextStyle(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          leading: Icon(
            Icons.warning_amber,
            color: Theme.of(context).colorScheme.error,
          ),
          onTap: () => _showWithdrawConfirmationDialog(context, viewModel),
        ),

        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
      ),
    );
  }

  Widget _buildInfoTile(
    BuildContext context, {
    required String title,
    required String value,
    IconData? icon,
  }) {
    return ListTile(
      title: Text(title),
      subtitle: Text(value),
      leading: icon != null ? Icon(icon) : null,
    );
  }

  Widget _buildNavigationTile(
    BuildContext context, {
    required String title,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return ListTile(
      title: Text(title),
      leading: icon != null ? Icon(icon) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  void _showWithdrawConfirmationDialog(
      BuildContext context, SettingsViewModel viewModel) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Withdraw from Study?'),
        content: const Text(
          'This will remove you from the study and delete your local data. '
          'This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              viewModel.resetAllSettings();
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All settings have been reset'),
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('Withdraw'),
          ),
        ],
      ),
    );
  }
}
