import 'package:flutter/material.dart';
import '../../services/bookmark_service.dart';
import '../../models/bacaan_model.dart';
import '../pencarian.dart';
import '../detail.dart';

class BookmarkPage extends StatefulWidget {
  
  const BookmarkPage({super.key});

  @override
  State<BookmarkPage> createState() => _BookmarkPageState();
}

class _BookmarkPageState extends State<BookmarkPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Mendaftarkan listener: Jika ada perubahan di service, jalankan setState
    BookmarkService.refreshNotifier.addListener(_handleRefresh);
  }

  @override
  void dispose() {
    // Penting: Hapus listener saat widget dihancurkan agar tidak memory leak
    BookmarkService.refreshNotifier.removeListener(_handleRefresh);
    _tabController.dispose();
    super.dispose();
  }

  // Fungsi yang dipanggil saat ada notifikasi perubahan data
  void _handleRefresh() {
    if (mounted) {
      setState(() {
        // Memicu FutureBuilder untuk mengambil data terbaru
      });
    }
  }

  String _convertDriveUrl(String? url, {bool isDownload = false}) {
    if (url == null || url.isEmpty) return "";
    if (url.contains("drive.google.com")) {
      try {
        final RegExp regExp = RegExp(r"(?:id=|\/d\/)([a-zA-Z0-9_-]+)");
        final match = regExp.firstMatch(url);
        if (match != null) {
          final String fileId = match.group(1)!;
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

  void _deleteBookmark(int bacaanId, String judul) async {
    try {
      await BookmarkService.toggleBookmark(bacaanId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Bookmark '$judul' dihapus"),
            backgroundColor: const Color(0xFFFFA771),
            behavior: SnackBarBehavior.floating,
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        // Kita tidak perlu setState manual di sini lagi karena 
        // toggleBookmark sudah memicu refreshNotifier
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Gagal menghapus: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _showSearchPopup() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1D213F),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          top: 20,
          left: 20,
          right: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              autofocus: true,
              style: const TextStyle(color: Colors.white, fontFamily: 'Outfit'),
              decoration: InputDecoration(
                hintText: "Cari di Bookmark...",
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF2E355B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
              onSubmitted: (value) {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PencarianPage(initialQuery: value),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/logo.png', width: 140),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: _showSearchPopup,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E355B),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        children: [
                          Expanded(
                            child: Text(
                              "Cari Judul Bacaan...",
                              style: TextStyle(
                                color: Colors.white38,
                                fontFamily: 'Outfit',
                                fontSize: 14,
                              ),
                            ),
                          ),
                          Icon(Icons.search, color: Colors.white54, size: 22),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Kumpulan bacaan yang Kamu Tandai",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Outfit',
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            TabBar(
              controller: _tabController,
              indicatorColor: const Color(0xFFFFA771),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white54,
              labelStyle: const TextStyle(
                fontFamily: 'Outfit',
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              tabs: const [
                Tab(text: "E-Book"),
                Tab(text: "Komik"),
              ],
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildBookmarkGrid("EBOOK"),
                  _buildBookmarkGrid("KOMIK"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookmarkGrid(String kategoriTarget) {
    return FutureBuilder<List<dynamic>>(
      // Gunakan FutureBuilder seperti biasa
      future: BookmarkService.getAll(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFA771)),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return _buildEmptyState(kategoriTarget);
        }

        final List<BacaanModel> filteredData = [];
        for (var item in snapshot.data!) {
          if (item['bacaan'] != null) {
            final book = BacaanModel.fromJson(item['bacaan']);
            String kategoriBook =
                book.kategori.toString().split('.').last.toUpperCase();

            if (kategoriBook == kategoriTarget.toUpperCase()) {
              filteredData.add(book);
            }
          }
        }

        if (filteredData.isEmpty) {
          return _buildEmptyState(kategoriTarget);
        }

        return GridView.builder(
          padding: const EdgeInsets.all(25),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.65,
            crossAxisSpacing: 20,
            mainAxisSpacing: 25,
          ),
          itemCount: filteredData.length,
          itemBuilder: (context, index) {
            final book = filteredData[index];
            return _buildBookCard(book);
          },
        );
      },
    );
  }

  Widget _buildEmptyState(String kategori) {
    return Center(
      child: Text(
        "Belum ada bookmark di $kategori",
        style: const TextStyle(color: Colors.white38, fontFamily: 'Outfit'),
      ),
    );
  }

  Widget _buildBookCard(BacaanModel book) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailBacaanPage(bacaanId: book.bacaanId),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFF5D668E),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      _convertDriveUrl(book.cover),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) =>
                          const Center(
                        child: Icon(Icons.broken_image,
                            color: Colors.white24, size: 40),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(book.judul,
                  style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'Outfit',
                      fontSize: 13,
                      fontWeight: FontWeight.bold),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              Text(
                book.penulis,
                style: const TextStyle(
                  color: Colors.white54,
                  fontFamily: 'Outfit',
                  fontSize: 11,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        Positioned(
          top: -10,
          right: 10,
          child: Icon(Icons.bookmark, color: const Color(0xFFFFA771), size: 40),
        ),
        Positioned(
          top: 5,
          left: 5,
          child: GestureDetector(
            onTap: () => _deleteBookmark(book.bacaanId, book.judul),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.8), shape: BoxShape.circle),
              child: const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }
}