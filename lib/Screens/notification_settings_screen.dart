import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart'; // 🔥 Waxaa lagu daray keydinta talifoonka

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _enableAllNotifications = true;
  bool _districtAlertsOnly = true;
  bool _criticalThreatsOnly = false;
  String _myHomeDistrict = "Hodan";

  final List<String> banadirDistricts = [
    'Abdiaziz', 'Bondhere', 'Daynile', 'Darasalam', 'Dharkenley',
    'Garasbaley', 'Hamar Jajab', 'Hamar Weyne', 'Heliwa', 'Hodan',
    'Howlwadag', 'Kaxda', 'Karan', 'Shangani', 'Shibis',
    'Waberi', 'Wadajir', 'Warta Nabadda', 'Yaqshid', 'Kahda'
  ];

  @override
  void college() {
    super.initState();
    _loadSettings(); // 🔥 Markuu boggu furmo, soo rari wixii hore u keydsanaa
  }

  // 1. SHAQADA SOO RARAYSA XOGTA (LOAD SETTINGS)
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _enableAllNotifications = prefs.getBool('enableNotifications') ?? true;
      _districtAlertsOnly = prefs.getBool('districtAlertsOnly') ?? true;
      _criticalThreatsOnly = prefs.getBool('criticalThreatsOnly') ?? false;
      _myHomeDistrict = prefs.getString('homeDistrict') ?? "Hodan";
    });
  }

  // 2. SHAQADA KEYDINAYSA XOGTA (SAVE SETTINGS)
  Future<void> _saveNotificationSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('enableNotifications', _enableAllNotifications);
    await prefs.setBool('districtAlertsOnly', _districtAlertsOnly);
    await prefs.setBool('criticalThreatsOnly', _criticalThreatsOnly);
    await prefs.setString('homeDistrict', _myHomeDistrict);

    Get.snackbar(
      'Preferences Saved',
      _enableAllNotifications
          ? 'Push Notifications enabled for $_myHomeDistrict.'
          : 'Push Notifications disabled. You will only see alerts inside the app.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: _enableAllNotifications ? Colors.green : Colors.orange,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Notification Settings',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF2563EB),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Alert Preferences',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
              const Text(
                'Choose how and when you want to receive local threat alerts.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              // 1. MASTER SWITCH
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.withOpacity(0.1)),
                ),
                child: SwitchListTile(
                  activeColor: const Color(0xFF2563EB),
                  title: const Text(
                    'Allow Push Notifications',
                    style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  subtitle: const Text('Receive instant security alerts on your device.'),
                  value: _enableAllNotifications,
                  onChanged: (bool value) {
                    setState(() {
                      _enableAllNotifications = value;
                    });
                  },
                ),
              ),
              const SizedBox(height: 24),

              // QAYBTA DEGMOOYINKA (Way qarsoomaysaa hadday OFF tahay laakiin xogta waa la arki karaa gudaha app-ka)
              if (_enableAllNotifications) ...[
                const Text(
                  'District-Based Targeting',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 0.5),
                ),
                const SizedBox(height: 12),

                _buildInputLabel('Select Your Current District'),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.blue.withOpacity(0.15)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _myHomeDistrict,
                      isExpanded: true,
                      dropdownColor: Colors.white,
                      icon: const Icon(Icons.location_on, color: Color(0xFF2563EB)),
                      style: const TextStyle(color: Color(0xFF1E293B), fontSize: 16, fontWeight: FontWeight.w500),
                      items: banadirDistricts.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (newValue) {
                        setState(() {
                          _myHomeDistrict = newValue!;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blue.withOpacity(0.1)),
                  ),
                  child: SwitchListTile(
                    activeColor: const Color(0xFF2563EB),
                    title: Text(
                      'Only Alerts for $_myHomeDistrict',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    subtitle: Text('Filter out threats and only notify me about crimes in $_myHomeDistrict.'),
                    value: _districtAlertsOnly,
                    onChanged: (bool value) {
                      setState(() {
                        _districtAlertsOnly = value;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),

                Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.blue.withOpacity(0.1)),
                  ),
                  child: SwitchListTile(
                    activeColor: const Color(0xFF2563EB),
                    title: const Text(
                      'High-Level Threats Only',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                    ),
                    subtitle: const Text('Only send notifications for severe and high-risk crimes.'),
                    value: _criticalThreatsOnly,
                    onChanged: (bool value) {
                      setState(() {
                        _criticalThreatsOnly = value;
                      });
                    },
                  ),
                ),
              ],

              const SizedBox(height: 48),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _saveNotificationSettings,
                  child: const Text(
                    'Save Preferences',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputLabel(String labelText) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
      child: Text(
        labelText,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
      ),
    );
  }
}