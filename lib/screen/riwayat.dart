import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141F47),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back,
                        color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "Profile",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Title Riwayat
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 22),
              child: Text(
                "Riwayat Bacaan",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600),
              ),
            ),

            const SizedBox(height: 10),

            // Line
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22),
              child: Container(
                height: 2,
                color: const Color(0xFFF5B987).withOpacity(0.6),
              ),
            ),

            const SizedBox(height: 20),

            // LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                children: [
                  historyItem("Pengaruh Teknologi Pendidikan dalam Pembelajaran"),
                  historyItem("Perancangan Aplikasi Digital Reading untuk Meningkatkan Literasi Digital"),
                  historyItem("Digital Innovation Adoption"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // List Item Component
  Widget historyItem(String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF2F355B),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          fontSize: 14)),
                  const SizedBox(height: 10),
                  Text("Di Baca pada : 20-10-2025",
                      style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.6))),
                ]),
          ),
          Icon(Icons.history,
              size: 26, color: Colors.white.withOpacity(0.7)),
        ],
      ),
    );
  }
}
