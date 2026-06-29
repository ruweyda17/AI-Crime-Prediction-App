import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class CrimeMapScreen extends StatefulWidget {
  const CrimeMapScreen({super.key});

  @override
  State<CrimeMapScreen> createState() => _CrimeMapScreenState();
}

class _CrimeMapScreenState extends State<CrimeMapScreen> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(2.0469, 45.3182); // Muqdisho

  String selectedFilter = "All";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // SafeArea waxay ka dhigaysaa in Header-ka uu ka hooseeyo saacadda
      body: SafeArea(
        child: Stack(
          children: [
            // 1. Khariidadda
            Positioned.fill(
              child: GoogleMap(
                onMapCreated: (controller) => mapController = controller,
                initialCameraPosition: CameraPosition(target: _center, zoom: 14.0),
              ),
            ),

            // 2. Qaybta Sare (Header, Arrow, & Filters)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                decoration: const BoxDecoration(
                  color: Colors.blueAccent,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        // Badhanka Dib-u-noqoshada oo shaqaynaya
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        ),
                        const SizedBox(width: 15),
                        const Text("Crime Map", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const Text("Live tracking map · Muqdisho", style: TextStyle(color: Colors.white70)),
                    const SizedBox(height: 15),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildFilterChip("All"),
                          _buildFilterChip("Theft"),
                          _buildFilterChip("Assault"),
                          _buildFilterChip("Vandalism"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 3. Liiska (Draggable Sheet)
            DraggableScrollableSheet(
              initialChildSize: 0.35,
              minChildSize: 0.2,
              maxChildSize: 0.8,
              builder: (context, scrollController) {
                return Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                  ),
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(20),
                    children: [
                      Center(
                        child: Container(
                          width: 40, height: 5,
                          margin: const EdgeInsets.only(bottom: 20),
                          decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                      const Text("Recent Incidents Nearby", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 15),
                      _buildIncidentTile("Assault", "Hodan District", "High", Colors.redAccent, Icons.warning_amber_rounded),
                      _buildIncidentTile("Theft", "Wadajir", "Medium", Colors.orange, Icons.lightbulb_outline),
                      _buildIncidentTile("Vandalism", "Warta Nabadda", "Low", Colors.teal, Icons.format_paint),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label) {
    bool isSelected = selectedFilter == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = label;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.white24,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label, style: TextStyle(color: isSelected ? Colors.blueAccent : Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildIncidentTile(String title, String loc, String level, Color color, IconData icon) {
    return ListTile(
      leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: color)
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(loc),
      trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(color: color.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(15)),
          child: Text(level, style: TextStyle(color: color, fontWeight: FontWeight.bold))
      ),
    );
  }
}