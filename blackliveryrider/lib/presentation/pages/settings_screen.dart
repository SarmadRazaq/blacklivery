import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'emergency_contacts_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _darkMode = true;
  bool _unlockWithFaceId = true;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      appBar: AppBar(
        backgroundColor: AppColors.bgPri,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.inputBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          'Settings',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Security section - Face ID and Emergency Contacts
            _buildToggleItem(
              icon: Icons.face,
              title: 'Unlock with Face ID',
              value: _unlockWithFaceId,
              onChanged: (value) {
                setState(() {
                  _unlockWithFaceId = value;
                });
              },
            ),

            const SizedBox(height: 12),

            _buildMenuItem(
              icon: Icons.contact_emergency_outlined,
              title: 'Emergency Contacts',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EmergencyContactsScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // Notifications section
            Text(
              'Notifications',
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),

            _buildToggleItem(
              icon: Icons.notifications_outlined,
              title: 'Push Notifications',
              value: _pushNotifications,
              onChanged: (value) {
                setState(() {
                  _pushNotifications = value;
                });
              },
            ),

            const SizedBox(height: 12),

            _buildToggleItem(
              icon: Icons.email_outlined,
              title: 'Email Notifications',
              value: _emailNotifications,
              onChanged: (value) {
                setState(() {
                  _emailNotifications = value;
                });
              },
            ),

            const SizedBox(height: 12),

            _buildToggleItem(
              icon: Icons.sms_outlined,
              title: 'SMS Notifications',
              value: _smsNotifications,
              onChanged: (value) {
                setState(() {
                  _smsNotifications = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Appearance section
            Text(
              'Appearance',
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),

            _buildToggleItem(
              icon: Icons.dark_mode_outlined,
              title: 'Dark Mode',
              value: _darkMode,
              onChanged: (value) {
                setState(() {
                  _darkMode = value;
                });
              },
            ),

            const SizedBox(height: 24),

            // Language section
            Text(
              'Language',
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),

            _buildLanguageSelector(),

            const SizedBox(height: 24),

            // Data & Privacy section
            Text(
              'Data & Privacy',
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 12),

            _buildMenuItem(
              icon: Icons.download_outlined,
              title: 'Download My Data',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Data download request submitted'),
                  ),
                );
              },
            ),

            const SizedBox(height: 12),

            _buildMenuItem(
              icon: Icons.delete_sweep_outlined,
              title: 'Clear Cache',
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Cache cleared')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.txtInactive,
            size: 22,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: AppTextStyles.body.copyWith(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.yellow90,
            activeTrackColor: AppColors.yellow90.withOpacity(0.3),
            inactiveThumbColor: AppColors.txtInactive,
            inactiveTrackColor: AppColors.inputBorder,
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector() {
    return GestureDetector(
      onTap: _showLanguageSheet,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: [
            Icon(
              Icons.language,
              color: AppColors.txtInactive,
              size: 22,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                'Language',
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
            Text(
              _selectedLanguage,
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.chevron_right,
              color: AppColors.txtInactive,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.txtInactive,
              size: 22,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.txtInactive,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSheet() {
    final languages = ['English', 'Spanish', 'French', 'German', 'Chinese'];

    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgSec,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.inputBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Select Language',
              style: AppTextStyles.heading3,
            ),
            const SizedBox(height: 24),
            ...languages.map((lang) => ListTile(
                  title: Text(
                    lang,
                    style: AppTextStyles.body.copyWith(
                      color: _selectedLanguage == lang
                          ? AppColors.yellow90
                          : Colors.white,
                    ),
                  ),
                  trailing: _selectedLanguage == lang
                      ? Icon(Icons.check, color: AppColors.yellow90)
                      : null,
                  onTap: () {
                    setState(() {
                      _selectedLanguage = lang;
                    });
                    Navigator.pop(context);
                  },
                )),
          ],
        ),
      ),
    );
  }
}
