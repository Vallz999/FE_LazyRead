import 'package:flutter/material.dart';
import 'package:my_app/screen/pdf_viewer.dart';
import '../models/bacaan_model.dart'; // Import model baru
import '../services/bacaan_service.dart';
import '../services/bookmark_service.dart';
import '../services/history_service.dart';

class DetailBacaanPage extends StatefulWidget {
  final int bacaanId;
  const DetailBacaanPage({super.key, required this.bacaanId});

  @override
  State<DetailBacaanPage> createState() => _DetailBacaanPageState();
}

class _DetailBacaanPageState extends State<DetailBacaanPage> {
  bool _isBookmarkLoading = false;

  // ==================== CONVERTER DRIVE (KONSISTEN DENGAN HOME) ====================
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

  // ==================== LOGIKA BOOKMARK ====================
  void _handleBookmark(String judul) async {
    setState(() => _isBookmarkLoading = true);
    try {
      await BookmarkService.toggleBookmark(widget.bacaanId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Berhasil mengubah bookmark $judul")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal memperbarui bookmark")),
        );
      }
    } finally {
      if (mounted) setState(() => _isBookmarkLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: FutureBuilder<BacaanModel?>( // Menggunakan Model
        future: BacaanService.getById(widget.bacaanId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFFA771)),
            );
          }
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(
              child: Text("Data tidak ditemukan",
                  style: TextStyle(color: Colors.white)),
            );
          }

          final data = snapshot.data!;
          return Stack(
            children: [
              // 1. Background Layer Atas
              Container(
                height: MediaQuery.of(context).size.height * 0.45,
                color: const Color(0xFF252B4D),
              ),

              // 2. Layer Konten Utama
              SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      // Tombol Kembali
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(left: 20),
                          decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                  width: 1)),
                          child: TextButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back_ios_new,
                                color: Colors.white, size: 16),
                            label: const Text(
                              "Beranda",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Cover Image
                      Center(
                        child: Container(
                          width: 180,
                          height: 260,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                            image: DecorationImage(
                              image: NetworkImage(_convertDriveUrl(data.cover)),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Container Bawah Melengkung
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xFF2D325A),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            topRight: Radius.circular(30),
                          ),
                        ),
                        child: Column(
                          children: [
                            const SizedBox(height: 30),

                            // Judul Buku
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
                              child: Text(
                                data.judul,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: 'Outfit',
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),

                            const SizedBox(height: 30),

                            // Tombol Bookmark
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 40),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: double.infinity,
                                    height: 50,
                                    child: ElevatedButton(
                                      onPressed: _isBookmarkLoading
                                          ? null
                                          : () => _handleBookmark(data.judul),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFFF2B68D),
                                        foregroundColor: const Color(0xFF2D325A),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(15),
                                        ),
                                      ),
                                      child: _isBookmarkLoading
                                          ? const CircularProgressIndicator()
                                          : const Text(
                                              "Tambahkan ke Book Mark",
                                              style: TextStyle(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 16),
                                            ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 25),
                            const Divider(color: Colors.white10, indent: 25, endIndent: 25),

                            // Card Detail Buku
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 25),
                              width: double.infinity,
                              padding: const EdgeInsets.all(25),
                              decoration: BoxDecoration(
                                  color: const Color(0xFF4A527A).withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(20)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Detail Buku :",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 17),
                                  ),
                                  const SizedBox(height: 20),
                                  _buildInfoRow("Penulis", data.penulis),
                                  _buildInfoRow("Penerbit", data.penerbit),
                                  _buildInfoRow("Tahun terbit", data.tahunTerbit.toString()),
                                  _buildInfoRow("Kategori", data.kategori),
                                  _buildInfoRow("Deskripsi", data.deskripsi, isDescription: true),
                                ],
                              ),
                            ),

                            const SizedBox(height: 40),

                            // Bagian Mulai Baca
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 25),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Mulai Baca",
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 15),
                                  InkWell(
                                    onTap: () => _navigatePDF(data),
                                    borderRadius: BorderRadius.circular(15),
                                    child: Container(
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius: BorderRadius.circular(15)),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  data.judul,
                                                  style: const TextStyle(
                                                      color: Color(0xFF1D213F),
                                                      fontWeight: FontWeight.w800,
                                                      fontSize: 16),
                                                  maxLines: 1,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                const Text("Ketuk untuk membuka PDF",
                                                  style: TextStyle(color: Colors.black54, fontSize: 12)),
                                              ],
                                            ),
                                          ),
                                          const Icon(Icons.arrow_forward_ios_rounded, color: Color(0xFF2D325A)),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 60),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isDescription = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: Colors.white.withOpacity(0.6), fontSize: 13)),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w600),
            maxLines: isDescription ? 10 : 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ==================== LOGIKA NAVIGASI PDF & HISTORY ====================
  Future<void> _navigatePDF(BacaanModel data) async {
    // 1. Catat ke riwayat
    try {
      await HistoryService.addHistory(data.bacaanId);
    } catch (e) {
      debugPrint("Gagal mencatat history: $e");
    }

    // 2. Persiapan URL PDF
    if (data.sumber.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Link PDF tidak ditemukan")),
      );
      return;
    }

    // Gunakan converter khusus download untuk PDF
    String finalUrl = _convertDriveUrl(data.sumber, isDownload: true);

    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PDFViewerPage(
          url: finalUrl,
          judul: data.judul,
        ),
      ),
    );
  }
}