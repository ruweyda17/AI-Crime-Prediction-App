import 'package:flutter/material.dart';
import 'prediction_result_screen.dart';

class PredictionScreen extends StatefulWidget {
  const PredictionScreen({super.key});

  @override
  State<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen> {
  final _timeController = TextEditingController();

  String? _selectedIncidentType;
  String? _selectedLocation;

  final List<String> _incidentTypes = [
    'Cyber Theft', 'Phishing', 'Robbery', 'Fraud', 'Unauthorized Access',
  ];

  final List<String> _locations = [
    'Abdiaziz', 'Bondhere', 'Daynile', 'Darasalam', 'Dharkenley',
    'Garasbaley', 'Hamar Jajab', 'Hamar Weyne', 'Heliwa', 'Hodan',
    'Howlwadag', 'Kaxda', 'Karan', 'Shangani', 'Shibis',
    'Waberi', 'Wadajir', 'Warta Nabadda', 'Yaqshid', 'Kahda'
  ];

  @override
  void dispose() {
    _timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 160.0,
            floating: false,
            pinned: true,
            backgroundColor: const Color(0xFF0D47A1),
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('AI Crime Prediction', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
                    ),
                    child: Column(
                      children: [
                        _buildDropdown(
                          hint: 'Xaafadda dooro',
                          icon: Icons.map_rounded,
                          value: _selectedLocation,
                          items: _locations,
                          onChanged: (val) => setState(() => _selectedLocation = val),
                        ),
                        const SizedBox(height: 16),
                        _buildInputField('Time (e.g. 10:30 PM)', Icons.schedule_rounded, _timeController),
                        const SizedBox(height: 16),
                        _buildDropdown(
                          hint: 'Nooca Dambiga dooro',
                          icon: Icons.warning_amber_rounded,
                          value: _selectedIncidentType,
                          items: _incidentTypes,
                          onChanged: (val) => setState(() => _selectedIncidentType = val),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_selectedLocation != null && _selectedIncidentType != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PredictionResultScreen(
                                location: _selectedLocation!,
                                time: _timeController.text.isEmpty ? 'Not Specified' : _timeController.text,
                                incidentType: _selectedIncidentType!,
                              ),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Fadlan buuxi dhammaan xogta!')));
                        }
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D47A1), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20))),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [Icon(Icons.auto_awesome_rounded), SizedBox(width: 10), Text('RUN AI PREDICTION', style: TextStyle(fontWeight: FontWeight.bold))],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required String hint,
    required IconData icon,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(16)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          dropdownColor: Colors.white, // Asalka liiska oo Caddaan ah
          style: const TextStyle(color: Colors.black, fontSize: 16), // Qoraalka liiska oo Madow ah
          hint: Row(children: [Icon(icon, color: const Color(0xFF0D47A1)), const SizedBox(width: 12), Text(hint, style: const TextStyle(color: Colors.grey))]),
          value: value,
          onChanged: onChanged,
          items: items.map((item) => DropdownMenuItem(
            value: item,
            child: Text(item, style: const TextStyle(color: Colors.black)),
          )).toList(),
        ),
      ),
    );
  }

  Widget _buildInputField(String hint, IconData icon, TextEditingController controller) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.black),
      decoration: InputDecoration(
        labelText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF0D47A1)),
        filled: true,
        fillColor: const Color(0xFFF8FAFC),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
  }
}