import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:crime_prediction_app/Screens/welcome_screen.dart';
import 'package:get/get.dart';
import 'Screens/home_screen.dart'; // Hubi in import-kaan uu sax yahay

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Crime Prediction',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const WelcomeScreen(),

      // 🔥 XALKA: Halkan waxaan ku qeexnay routes-ka si uu 'Get.offAllNamed('/home')' u ogaado meel uu u aado
      getPages: [
        GetPage(name: '/', page: () => const WelcomeScreen()),
        GetPage(name: '/home', page: () => const HomeScreen()), // Kani ayaa xallinaya error-ka cas
      ],
    );
  }
}