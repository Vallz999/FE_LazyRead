import 'package:flutter/material.dart';
import '../services/bacaan_service.dart';
import '../models/bacaan_model.dart'; // Menggunakan model baru
import 'detail.dart';

class PencarianPage extends StatefulWidget {
  final String initialQuery;
  const PencarianPage({super.key, this.initialQuery = ""});

  @override
  State<PencarianPage> createState() => _PencarianPageState();
}

class _PencarianPageState extends State<PencarianPage> {
  final TextEditingController _searchController = TextEditingController();
  late Future<List<BacaanModel>> _searchResult;
  

  @override
  void initState() {
    super.initState();
    _searchController.text = widget.initialQuery;
    _performSearch();
  }

  // ==================== FUNGSI CONVERTER DRIVE (Konsisten dengan Home) ====================
   String _convertDriveUrl(String? url, {bool isDownload = false}) {
    if (url == null || url.isEmpty) return "";
    if (url.contains("drive.google.com")) {
      try {
        final RegExp regExp = RegExp(r"(?:id=|\/d\/)([a-zA-Z0-9_-]+)");
        final match = regExp.firstMatch(url);
        if (match != null) {
          final String fileId = match.group(1)!;
          // Jika download (untuk PDF), jika view (untuk Cover)
          return isDownload 
              ? "https://drive.google.com/uc?export=download&id=$fileId"
              : "https://lh3.googleusercontent.com/u/0/d/$fileId=s1000"; // Sesuai permintaan: tidak diubah logic home-nya
        }
      } catch (e) {
        return url;
      }
    }
    return url;
  }

  // Fungsi untuk memicu pencarian ke backend
  void _performSearch() {
    setState(() {
      _searchResult = BacaanService.getAll().then((data) {
        if (_searchController.text.isEmpty) return data;
        // Filter berdasarkan judul menggunakan properti model
        return data
            .where(
              (item) => item.judul.toLowerCase().contains(
                    _searchController.text.toLowerCase(),
                  ),
            )
            .toList();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Header: Back Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Row(
                  children: const [
                    Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text(
                      "Beranda",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Outfit',
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 2. Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                controller: _searchController,
                style: const TextStyle(
                  color: Colors.white,
                  fontFamily: 'Outfit',
                ),
                decoration: InputDecoration(
                  hintText: "Cari Judul Bacaan...",
                  hintStyle: const TextStyle(color: Colors.white38),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: const Color(0xFF2E355B),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
                onSubmitted: (value) => _performSearch(),
              ),
            ),

            const SizedBox(height: 25),

            // 3. Container Hasil Pencarian
            Expanded(
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 15),
                decoration: const BoxDecoration(
                  color: Color(0xFF3F466E),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
                  border: Border(
                    top: BorderSide(color: Color(0xFFFFA771), width: 3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        "Hasil Pencarian Untuk \"${_searchController.text}\"",
                        style: const TextStyle(
                          color: Colors.white70,
                          fontFamily: 'Outfit',
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Divider(color: Colors.white12),

                    // 4. List Hasil
                    Expanded(
                      child: FutureBuilder<List<BacaanModel>>(
                        future: _searchResult,
                        builder: (context, snapshot) {
                          if (snapshot.connectionState == ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Color(0xFFFFA771),
                              ),
                            );
                          }

                          if (snapshot.hasError) {
                            return Center(
                              child: Text(
                                "Terjadi kesalahan",
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            );
                          }

                          if (!snapshot.hasData || snapshot.data!.isEmpty) {
                            return const Center(
                              child: Text(
                                "Tidak menemukan Hasil Pencarian",
                                style: TextStyle(
                                  color: Colors.white38,
                                  fontFamily: 'Outfit',
                                ),
                              ),
                            );
                          }

                          final results = snapshot.data!;
                          return ListView.builder(
                            padding: const EdgeInsets.all(10),
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final item = results[index];
                              final coverUrl = _convertDriveUrl(item.cover);

                              return ListTile(
                                leading: Container(
                                  width: 50,
                                  height: 70,
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: coverUrl.isNotEmpty
                                        ? Image.network(
                                            coverUrl,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) => 
                                              const Icon(Icons.broken_image, color: Colors.white24),
                                          )
                                        : const Icon(Icons.book, color: Colors.white24),
                                  ),
                                ),
                                title: Text(
                                  item.judul,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontFamily: 'Outfit',
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                subtitle: Text(
                                  "${item.kategori} • ${item.penulis}",
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12,
                                    fontFamily: 'Outfit',
                                  ),
                                ),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DetailBacaanPage(bacaanId: item.bacaanId),
                                    ),
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}