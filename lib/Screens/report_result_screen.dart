import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:get/get.dart';

class ReportResultScreen extends StatelessWidget {
  final String issueType;
  final String amount;
  final String description;
  final String district;

  const ReportResultScreen({
    Key? key,
    required this.issueType,
    required this.amount,
    required this.description,
    required this.district,
  }) : super(key: key);

  Future<void> sendAlertAndSaveReport() async {
    try {
      DatabaseReference ref = FirebaseDatabase.instance.ref("incidents").push();

      Map<String, dynamic> reportData = {
        'incidentType': issueType,
        'district': district,
        'threatLevel': 'High Threat',
        'amount': amount,
        'description': description,
        'timestamp': DateTime.now().toIso8601String(),
        'status': 'Sent to Authorities',
      };

      await ref.set(reportData);

      Get.snackbar(
        'Alert Sent Successfully',
        'Incident saved and authorities have been notified.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      Get.offAllNamed('/home');

    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to send alert: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ⚪ Background-ka waa Caddaan
      appBar: AppBar(
        title: const Text(
          'Sentinel Threat Assessment',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF2563EB), // 💙 Midabka AppBar-ka waa Buluug
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.gpp_bad, size: 80, color: Colors.red),
              ),
              const SizedBox(height: 24),
              const Text(
                'Threat Assessment Result',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please review the crime details below before sending.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),

              // 🪙 KAARKA XOGTA
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.blue.withOpacity(0.15)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.02),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildDetailRow('Crime Type:', issueType.toUpperCase(), Colors.red),
                    // 🔥 Halkan waa la saxay: "Color(0 oblivion)" waa laga saaray
                    Divider(height: 24, color: Colors.grey.withOpacity(0.2)),
                    _buildDetailRow('District:', district, const Color(0xFF1E293B)),
                    Divider(height: 24, color: Colors.grey.withOpacity(0.2)),
                    _buildDetailRow('Amount:', '\$$amount', Colors.green),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // 🛑 BATOONKA DIRISTA
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  icon: const Icon(Icons.notification_important, color: Colors.white),
                  label: const Text(
                    'SEND ALERT / SAVE REPORT',
                    style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                  ),
                  onPressed: () async {
                    print(">>> BATOONKA WAA LA RIIXAY <<<");
                    await sendAlertAndSaveReport();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, Color valueColor) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.grey),
        ),
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }
}