import 'package:flutter/material.dart';
import 'screen/startup.dart'; // Import file startup kamu

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lazy Read',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Mengatur font default aplikasi ke Outfit sesuai pubspec kamu
        fontFamily: 'Outfit',
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman pertama yang dibuka adalah StartupPage
      home: const StartupPage(), 
    );
  }
}