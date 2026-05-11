import 'package:flutter/material.dart';
import 'package:feedu/core/constants/app_colors.dart';

class SettingsSectionWidget extends StatelessWidget {
  const SettingsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          _SettingsRow(
            icon: Icons.dark_mode_outlined,
            label: 'Dark Mode',
            trailing: Switch(value: false, onChanged: (_) {}),
          ),
          const Divider(),
          _SettingsRow(
            icon: Icons.language_outlined,
            label: 'Language',
            trailing: DropdownButton<String>(
              value: 'English',
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'English', child: Text('English')),
                DropdownMenuItem(value: 'Arabic', child: Text('Arabic')),
              ],
              onChanged: (_) {},
            ),
          ),
          const Divider(),
          _SettingsRow(
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
        ],
      ),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;

  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.textSecondary),
        const SizedBox(width: 16),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
        ),
        trailing,
      ],
    );
  }
}
