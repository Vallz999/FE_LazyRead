import 'dart:async';
import 'package:flutter/material.dart';
import 'login.dart'; // Pastikan nama file ini sesuai di folder screen kamu

class StartupPage extends StatefulWidget {
  const StartupPage({super.key});

  @override
  State<StartupPage> createState() => _StartupPageState();
}

class _StartupPageState extends State<StartupPage> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    
    // Efek Fade-in dimulai setelah 500ms
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _opacity = 1.0;
        });
      }
    });

    // Berpindah ke halaman login setelah 5 detik
    Timer(const Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (context, animation, secondaryAnimation) => const LoginScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Gambar Background Perpustakaan
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/Bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 2. Overlay Gradasi Gelap (Agar desain tidak kaku)
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.2),
                  const Color(0xFF14172B).withOpacity(0.9), // Biru gelap sesuai figma
                ],
              ),
            ),
          ),

          // 3. Konten Utama
          Center(
            child: AnimatedOpacity(
              duration: const Duration(seconds: 2),
              opacity: _opacity,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo
                  Image.asset(
                    'assets/logo.png',
                    width: 200, // Sesuaikan ukuran logo
                  ),
                  const SizedBox(height: 24),
                  
                  // Teks Deskripsi dengan Font Outfit
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Text(
                      'Tempat baca modern ya di lazy read\ncari sumber bacaan kamu disini kawan',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Outfit', // Menggunakan font custom kamu
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        height: 1.5,
                        letterSpacing: 0.5,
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
}