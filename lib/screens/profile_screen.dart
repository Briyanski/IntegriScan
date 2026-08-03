import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 110),
        children: [
          Text('Account', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
            child: Row(
              children: [
                CircleAvatar(radius: 32, backgroundColor: scheme.primary.withOpacity(0.15), child: Icon(Icons.person, size: 32, color: scheme.primary)),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Jane Doe', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      SizedBox(height: 2),
                      Text('jane.doe@email.com', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                const Icon(Icons.edit_outlined, color: Colors.grey, size: 20),
              ],
            ),
          ),

          const SizedBox(height: 24),
          const _SectionLabel('Preferences'),
          _SettingsTile(icon: Icons.notifications_none_rounded, label: 'Notifications', trailing: Switch(value: true, onChanged: (_) {})),
          _SettingsTile(icon: Icons.dark_mode_outlined, label: 'Dark mode', trailing: Switch(value: false, onChanged: (_) {})),
          _SettingsTile(icon: Icons.language_rounded, label: 'Language', trailing: const Text('English', style: TextStyle(color: Colors.grey))),

          const SizedBox(height: 20),
          const _SectionLabel('Data & Privacy'),
          _SettingsTile(icon: Icons.folder_outlined, label: 'Scan history', onTap: () {}),
          _SettingsTile(icon: Icons.privacy_tip_outlined, label: 'Privacy policy', onTap: () {}),
          _SettingsTile(icon: Icons.download_outlined, label: 'Export my data', onTap: () {}),

          const SizedBox(height: 20),
          const _SectionLabel('Support'),
          _SettingsTile(icon: Icons.help_outline_rounded, label: 'Help center', onTap: () {}),
          _SettingsTile(icon: Icons.info_outline_rounded, label: 'About this app', onTap: () {}),

          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
              label: const Text('Log out', style: TextStyle(color: Colors.redAccent)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Colors.redAccent),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 4),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({required this.icon, required this.label, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(icon, color: Colors.grey.shade700),
        title: Text(label, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500)),
        trailing: trailing ?? const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      ),
    );
  }
}