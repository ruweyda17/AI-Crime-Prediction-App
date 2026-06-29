import 'package:flutter/material.dart';
// Import-yada bogagga kale
import 'report_screen.dart';
import 'prediction_screen.dart';
import 'crime_map_screen.dart';
import 'profile_screen.dart';
import 'security_screen.dart';
import 'notification_settings_screen.dart';
import 'settings_screen.dart';
import 'alerts_screen.dart'; // 🔥 KAN BAA LAGU SOO DARAY: Si uu u ogaado shaashadda Live Alerts-ka

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0; // Kani wuxuu raad-raacayaa bogga la doortay

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeroHeader(),
              const SizedBox(height: 24),
              const Text("QUICK ACTIONS", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
              const SizedBox(height: 16),
              _buildActionGrid(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeroHeader() {
    return Container(
      width: double.infinity,
      height: 180,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(20)),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.circle, size: 8, color: Colors.greenAccent), SizedBox(width: 8), Text("System active & monitoring", style: TextStyle(color: Colors.white, fontSize: 12))]),
          ),
          const SizedBox(height: 16),
          const Text("Welcome, Sabrin ", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const Text("All systems running normally", style: TextStyle(color: Colors.white70, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildActionGrid() {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 0.9,
      children: [
        _buildActionItem("Report crime", "File a secure case", Icons.warning_amber_rounded, Colors.red.withOpacity(0.1), Colors.red, const ReportScreen()),
        _buildActionItem("AI prediction", "Threat analysis", Icons.psychology, Colors.blue.withOpacity(0.1), Colors.blue, const PredictionScreen()),
        _buildActionItem("Crime map", "Live tracking map", Icons.location_on, Colors.teal.withOpacity(0.1), Colors.teal, const CrimeMapScreen()),
        _buildActionItem("Profile", "Account settings", Icons.person_outline, Colors.green.withOpacity(0.1), Colors.green, const ProfileScreen()),
      ],
    );
  }

  Widget _buildActionItem(String title, String subtitle, IconData icon, Color bgColor, Color iconColor, Widget destination) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => destination)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFF8FAFC),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.blue.withOpacity(0.2)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: iconColor)), const Icon(Icons.chevron_right, color: Colors.grey)]),
            const Spacer(),
            Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16)),
            Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(color: const Color(0xFF1E293B), borderRadius: BorderRadius.circular(30)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home_outlined, "Home", 0),
          _buildNavItem(Icons.shield_outlined, "Security", 1),
          _buildNavItem(Icons.notifications_none, "Alerts", 2),
          _buildNavItem(Icons.settings_outlined, "Settings", 3),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });

        // Navigation logic
        if (index == 0) {
          // Home, hore ayaan u joognaa
        } else if (index == 1) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SecurityScreen()));
        } else if (index == 2) {
          // 🔥 XALKA: Halkan waxaa laga dhigay AlertsScreen() si uu u furo xogta dhabta ah ee Firebase
          Navigator.push(context, MaterialPageRoute(builder: (context) => const AlertsScreen()));
        } else if (index == 3) {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsScreen()));
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isSelected ? Colors.blue : Colors.white70),
          Text(label, style: TextStyle(color: isSelected ? Colors.blue : Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }
}