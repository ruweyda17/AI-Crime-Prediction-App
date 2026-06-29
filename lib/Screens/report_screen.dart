import 'package:flutter/material.dart';
import 'package:get/get.dart'; // Waxaan u soo ragnay ogeysiisyada snackbar-ka rasmiga ah
import 'report_result_screen.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({Key? key}) : super(key: key);

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final TextEditingController issueTypeController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String selectedDistrict = "Hodan";

  final List<String> banadirDistricts = [
    'Abdiaziz', 'Bondhere', 'Daynile', 'Darasalam', 'Dharkenley',
    'Garasbaley', 'Hamar Jajab', 'Hamar Weyne', 'Heliwa', 'Hodan',
    'Howlwadag', 'Kaxda', 'Karan', 'Shangani', 'Shibis',
    'Waberi', 'Wadajir', 'Warta Nabadda', 'Yaqshid', 'Kahda'
  ];

  // 🔥 SHAQADA XAQIIJINTA XOGTA (VALIDATION FUNCTION)
  void _validateAndSubmit() {
    String issueType = issueTypeController.text.trim();
    String amountStr = amountController.text.trim();
    String description = descriptionController.text.trim();

    // 1. Ma madhan yahay Nooca Dambiga?
    if (issueType.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter the crime or issue type.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    // 2. Ma madhan yahay Lacagta ama ma khaldan tahay?
    if (amountStr.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please enter the involved amount.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    double? amount = double.tryParse(amountStr);
    if (amount == null || amount <= 0) {
      Get.snackbar(
        'Invalid Amount',
        'Please enter a valid amount greater than 0.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    // 3. Ma madhan yahay Sharraxaaddu?
    if (description.isEmpty) {
      Get.snackbar(
        'Required Field',
        'Please provide a brief description of the incident.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
        margin: const EdgeInsets.all(10),
      );
      return;
    }

    // Haddii ay dhammaan sax yihiin, u gudbi bogga xiga
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportResultScreen(
          issueType: issueType,
          amount: amountStr,
          description: description,
          district: selectedDistrict,
        ),
      ),
    );
  }

  @override
  void dispose() {
    issueTypeController.dispose();
    amountController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Report Incident',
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
                'Incident Details',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
              const Text(
                'Provide accurate information for better AI threat analysis.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 30),

              _buildInputLabel('Issue / Crime Type'),
              TextField(
                controller: issueTypeController,
                style: const TextStyle(color: Color(0xFF1E293B)),
                decoration: _buildInputDecoration('e.g., Cyber Theft, Robbery, Fraud'),
              ),
              const SizedBox(height: 20),

              _buildInputLabel('Involved Amount (\$)'),
              TextField(
                controller: amountController,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Color(0xFF1E293B)),
                decoration: _buildInputDecoration('e.g., 1500'),
              ),
              const SizedBox(height: 20),

              _buildInputLabel('District (Banadir Region)'),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.blue.withOpacity(0.15)),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedDistrict,
                    isExpanded: true,
                    dropdownColor: Colors.white,
                    icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF2563EB)),
                    style: const TextStyle(color: Color(0xFF1E293B), fontSize: 16, fontWeight: FontWeight.w500),
                    items: banadirDistricts.map((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedDistrict = newValue!;
                      });
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              _buildInputLabel('Incident Description'),
              TextField(
                controller: descriptionController,
                maxLines: 4,
                style: const TextStyle(color: Color(0xFF1E293B)),
                decoration: _buildInputDecoration('Provide detailed information about the incident...'),
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: _validateAndSubmit, // 🔥 Halkan waxaa loogu yeeray shaqada xaqiijinta
                  child: const Text(
                    'Submit for AI Analysis',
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

  InputDecoration _buildInputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.black38, fontSize: 14),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.blue.withOpacity(0.15)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
      ),
    );
  }
}