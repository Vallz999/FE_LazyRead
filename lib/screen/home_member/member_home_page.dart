import 'package:flutter/material.dart';
import '../../services/bookmark_service.dart';
import '../../models/bacaan_model.dart';
import '../../services/bacaan_service.dart';
import 'bookmark.dart';
import '../profil.dart';
import '../pencarian.dart';
import '../detail.dart';

class MemberPage extends StatefulWidget {
  const MemberPage({super.key});

  @override
  State<MemberPage> createState() => _MemberPageState();
}

class _MemberPageState extends State<MemberPage> {
  int _currentIndex = 0;

  final List<Widget> _children = [
    const HomeContent(),
    const BookmarkPage(),
    const ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: IndexedStack(index: _currentIndex, children: _children),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
        ),
        child: BottomNavigationBar(
          backgroundColor: const Color(0xFF3F466E),
          currentIndex: _currentIndex,
          onTap: (index) => setState(() => _currentIndex = index),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFFFFA771),
          unselectedItemColor: Colors.white54,
          selectedLabelStyle: const TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: "Beranda",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bookmark_rounded),
              label: "Book Mark",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}

class HomeContent extends StatefulWidget {
  const HomeContent({super.key});

  @override
  State<HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<HomeContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  // ==================== FUNGSI CONVERTER DRIVE ====================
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
              onSubmitted: (value) {
                Navigator.pop(context);
                if (value.trim().isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PencarianPage(initialQuery: value),
                    ),
                  );
                }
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
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(25, 20, 25, 10),
            child: Image.asset('assets/logo.png', width: 140),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
            child: GestureDetector(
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
          ),
          TabBar(
            controller: _tabController,
            indicatorColor: const Color(0xFFFFA771),
            indicatorWeight: 3,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            labelStyle: const TextStyle(
              fontFamily: 'Outfit',
              fontWeight: FontWeight.bold,
            ),
            tabs: const [
              Tab(text: "E-Book"),
              Tab(text: "Komik"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildBookGrid("EBOOK"), _buildBookGrid("KOMIK")],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookGrid(String kategori) {
    return FutureBuilder<List<BacaanModel>>(
      future: BacaanService.getAll(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFA771)),
          );
        }
        if (snapshot.hasError) {
          return const Center(
            child: Text(
              "Gagal mengambil data",
              style: TextStyle(color: Colors.white),
            ),
          );
        }

        final filteredData = (snapshot.data ?? []).where((item) {
          return item.kategori.toUpperCase() == kategori.toUpperCase();
        }).toList();

        if (filteredData.isEmpty) {
          return const Center(
            child: Text(
              "Tidak ada data untuk kategori ini",
              style: TextStyle(color: Colors.white54, fontFamily: 'Outfit'),
            ),
          );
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
            final coverUrl = _convertDriveUrl(book.cover);

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                DetailBacaanPage(bacaanId: book.bacaanId),
                          ),
                        ),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF2D325A),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: Image.network(
                              coverUrl,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Center(
                                    child: Icon(
                                      Icons.broken_image,
                                      color: Colors.white24,
                                      size: 40,
                                    ),
                                  ),
                              loadingBuilder:
                                  (context, child, loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return const Center(
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    );
                                  },
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 5,
                        right: 5,
                        child: IconButton(
                          icon: const Icon(
                            Icons.bookmark_add_outlined,
                            color: Color(0xFFFFA771),
                          ),
                          onPressed: () async {
                            try {
                              // Memanggil Service Bookmark
                              await BookmarkService.toggleBookmark(
                                book.bacaanId,
                              );

                              // Memunculkan Notifikasi Berhasil
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Berhasil memperbarui bookmark "${book.judul}"',
                                      style: const TextStyle(
                                        fontFamily: 'Outfit',
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF1D213F),
                                      ),
                                    ),
                                    backgroundColor: const Color(0xFFFFA771),
                                    behavior: SnackBarBehavior.floating,
                                    duration: const Duration(seconds: 2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                );
                              }
                            } catch (e) {
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Gagal mengubah bookmark"),
                                  ),
                                );
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  book.judul,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Outfit',
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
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
            );
          },
        );
      },
    );
  }
}
