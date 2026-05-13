import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class StudentSettingsSectionWidget extends StatelessWidget {
  const StudentSettingsSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Settings', style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 1.h),
          _SettingsRow(
            icon: Icons.dark_mode_outlined,
            label: 'Dark Mode',
            trailing: Switch(
              value: false,
              onChanged: (_) {},
              thumbColor: WidgetStateProperty.all(Colors.white),
              trackColor: WidgetStateProperty.all(Colors.grey.shade300),
              trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
            ),
          ),
          Divider(color: Colors.grey.shade300),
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
          Divider(color: Colors.grey.shade300),
          _SettingsRow(
            icon: Icons.notifications_outlined,
            label: 'Notifications',
            trailing: Switch(
              value: true,
              onChanged: (_) {},
              activeColor: Colors.deepPurple,
            ),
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
        Icon(icon, color: Colors.grey, size: 5.w),
        SizedBox(width: 4.w),
        Expanded(
          child: Text(label, style: Theme.of(context).textTheme.bodyLarge),
        ),
        trailing,
      ],
    );
  }
}
