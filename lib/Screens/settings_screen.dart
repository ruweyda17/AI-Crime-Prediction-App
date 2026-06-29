import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'notification_settings_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('App Settings', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF2563EB),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Core Preferences', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B))),
              const Text('Configure your application alerts and system language.', style: TextStyle(fontSize: 14, color: Colors.grey)),
              const SizedBox(height: 30),

              // 1. Notification Settings
              _buildModernTile(
                icon: Icons.notifications_active_outlined,
                iconColor: Colors.blue,
                title: 'Notification Settings',
                subtitle: 'Manage local district and real-time alerts',
                onTap: () => Get.to(() => const NotificationSettingsScreen()),
              ),

              // 2. App Language
              _buildModernTile(
                icon: Icons.language_outlined,
                iconColor: Colors.purple,
                title: 'App Language',
                subtitle: 'Switch between English and Somali',
                onTap: () {
                  Get.defaultDialog(
                    title: "Select Language",
                    middleText: "Choose your preferred language for the app.",
                    actions: [
                      TextButton(onPressed: () => Get.back(), child: const Text("English")),
                      TextButton(onPressed: () => Get.back(), child: const Text("Somali")),
                    ],
                  );
                },
              ),

              // 3. Privacy Policy
              _buildModernTile(
                icon: Icons.shield_outlined,
                iconColor: Colors.green,
                title: 'Privacy Policy',
                subtitle: 'Read our terms and data policy',
                onTap: () {
                  Get.defaultDialog(
                    title: "Privacy Policy",
                    middleText: "This app protects your data with end-to-end encryption. Banking & Incident logs are stored securely.",
                    textConfirm: "OK",
                    onConfirm: () => Get.back(),
                  );
                },
              ),

              // 4. Application Version
              _buildModernTile(
                icon: Icons.info_outline,
                iconColor: Colors.orange,
                title: 'Application Version',
                subtitle: 'v1.0.0 (Banking & Incident System)',
                onTap: () {
                  showAboutDialog(
                    context: context,
                    applicationName: "Banking & Incident System",
                    applicationVersion: "1.0.0",
                    applicationLegalese: "© 2026 Ruweyda Abdulle",
                    applicationIcon: const Icon(Icons.security, size: 40, color: Color(0xFF2563EB)),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.withOpacity(0.05)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: iconColor, size: 24),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B), fontSize: 16)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}