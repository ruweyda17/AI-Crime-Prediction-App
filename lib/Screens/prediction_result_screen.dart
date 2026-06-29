import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PredictionResultScreen extends StatefulWidget {
  final String location;
  final String incidentType; // ← day beddelkii
  final String time;

  const PredictionResultScreen({
    super.key,
    required this.location,
    required this.incidentType,
    required this.time,
  });

  @override
  State<PredictionResultScreen> createState() => _PredictionResultScreenState();
}

class _PredictionResultScreenState extends State<PredictionResultScreen> {
  String threatLevel = "";
  bool isLoading = true;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    _saadaali();
  }

  Future<void> _saadaali() async {
    // ← URL-kaan bedel marka Colab link cusub siiso
    // HORE:

// CUSUB (link kaaga cusub):
    final url = Uri.parse('https://congenial-unbuckled-deflation.ngrok-free.dev/predict');

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "ngrok-skip-browser-warning": "true",
        },
        body: jsonEncode({
          "incident_type": widget.incidentType, // ← Hadda saxan
          "location": widget.location,
        }),
      ).timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("SERVER JAWAAB: $data"); // Debug
        print("THREAT: ${data['threat_level']}"); // Debug
        setState(() {
          threatLevel = data['threat_level']?.toString() ?? "ERROR";
          isLoading = false;
          hasError = false;
        });
      } else {
        setState(() {
          threatLevel = "Server Error: ${response.statusCode}";
          isLoading = false;
          hasError = true;
        });
      }
    } catch (e) {
      setState(() {
        threatLevel = "Serverka la ma xidhin karo.\nHubi Colab inuu soconayo.";
        isLoading = false;
        hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isHigh = threatLevel.contains("HIGH");

    // Midabada iyo icons-ka ku salaysan natiijada
    final Color mainColor = hasError
        ? Colors.orange
        : isHigh
        ? const Color(0xFFD32F2F)
        : const Color(0xFF2E7D32);

    final IconData mainIcon = hasError
        ? Icons.wifi_off_rounded
        : isHigh
        ? Icons.gpp_bad_rounded
        : Icons.verified_user_rounded;

    final String statusText = hasError
        ? "Khalad"
        : isHigh
        ? "Khatarta Sareysa"
        : "Khatarta Hooseysa";

    final Color bgColor = hasError
        ? const Color(0xFFFFF3E0)
        : isHigh
        ? const Color(0xFFFFEBEE)
        : const Color(0xFFE8F5E9);

    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),
      appBar: AppBar(
        title: const Text(
          "AI Analysis Result",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0D47A1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: isLoading
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF0D47A1)),
            SizedBox(height: 16),
            Text(
              "AI-ga wuxuu falanqeynayaa...",
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Natiijada weyn — Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: mainColor.withOpacity(0.3), width: 1.5),
              ),
              child: Column(
                children: [
                  Icon(mainIcon, size: 90, color: mainColor),
                  const SizedBox(height: 16),
                  Text(
                    statusText,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: mainColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    threatLevel,
                    style: TextStyle(
                      fontSize: 16,
                      color: mainColor.withOpacity(0.8),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Faahfaahinta — Details Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Macluumaadka Codsiga",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF0D47A1),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow(Icons.map_rounded, "Xaafadda", widget.location),
                  const Divider(height: 20),
                  _buildDetailRow(Icons.warning_amber_rounded, "Nooca Dambiga", widget.incidentType),
                  const Divider(height: 20),
                  _buildDetailRow(Icons.schedule_rounded, "Wakhtiga", widget.time),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Haddii khalad jiro — Dib u isku day
            if (hasError)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      isLoading = true;
                      hasError = false;
                      threatLevel = "";
                    });
                    _saadaali();
                  },
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text(
                    "Dib u isku day",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),

            // Ku laabo — Back button
            if (!hasError)
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text(
                    "Ku laabo",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF0D47A1),
                    side: const BorderSide(color: Color(0xFF0D47A1)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F5F9),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF0D47A1), size: 20),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Text(value,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87)),
          ],
        ),
      ],
    );
  }
}