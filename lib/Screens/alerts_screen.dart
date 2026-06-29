import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({Key? key}) : super(key: key);

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final DatabaseReference _databaseRef = FirebaseDatabase.instance.ref("incidents");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // ⚪ Background-ka waa Caddaan
      appBar: AppBar(
        title: const Text(
          'Live Crime Alerts',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E293B), // 💙 AppBar midabkiisa hoose
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: StreamBuilder(
        stream: _databaseRef.onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: Colors.red));
          }

          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_off, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('No alerts reported yet.', style: TextStyle(color: Colors.grey)),
                ],
              ),
            );
          }

          Map<dynamic, dynamic> map = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          List<dynamic> list = [];
          map.forEach((key, value) {
            list.add(value);
          });

          list.sort((a, b) => b['timestamp'].compareTo(a['timestamp']));

          return ListView.builder(
            itemCount: list.length,
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, index) {
              var alert = list[index];
              return Card(
                color: const Color(0xFFF8FAFC), // 🪙 Kaarka midabkiisa
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: Colors.blue.withOpacity(0.1)),
                ),
                elevation: 2,
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.red.withOpacity(0.1),
                    child: const Icon(Icons.warning_amber_rounded, color: Colors.red),
                  ),
                  title: Text(
                    '${alert['incidentType']}'.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('District: ${alert['district']}', style: const TextStyle(color: Colors.black54)),
                        Text('Amount: \$${alert['amount']}', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                        if (alert['description'] != null)
                          Text('Desc: ${alert['description']}', style: const TextStyle(color: Colors.black45, fontSize: 13)),
                      ],
                    ),
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.red.withOpacity(0.5)),
                    ),
                    // 🔥 Halkan waxaa dib loogu soo celiyey qoraalkii aad farta ku fiiqtay
                    child: const Text(
                      'HIGH THREAT',
                      style: TextStyle(fontSize: 11, color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}