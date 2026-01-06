import 'package:flutter/material.dart';
import '../../services/bacaan_service.dart';
import '../../models/bacaan_model.dart'; // Import Model
import '../pencarian.dart';
import '../profil.dart';
import '../detail.dart';
import 'cu.dart';
import 'delete.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const AdminHomePageContent(),
    const FormBacaanPage(),
    const ProfilPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF2E355B),
        currentIndex: _selectedIndex,
        selectedItemColor: const Color(0xFFFFA771),
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_rounded),
            label: 'Tambah',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class AdminHomePageContent extends StatefulWidget {
  const AdminHomePageContent({super.key});

  @override
  State<AdminHomePageContent> createState() => _AdminHomePageContentState();
}

class _AdminHomePageContentState extends State<AdminHomePageContent>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  // ==================== FUNGSI CONVERTER DRIVE (Sesuai Permintaan) ====================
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
                hintText: "Cari Judul Bacaan (Admin)...",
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

  // Menggunakan BacaanModel sebagai parameter
  void _showActionPopup(BacaanModel book) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1D213F),
        title: Text(
          book.judul,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit, color: Color(0xFFFFA771)),
              title: const Text(
                "Update Data",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () async {
                Navigator.pop(context); // Menutup bottom sheet/dialog jika ada
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    // KIRIM OBJEKNYA LANGSUNG, JANGAN .toJson()
                    builder: (_) => FormBacaanPage(book: book),
                  ),
                );
                if (result == true) setState(() {});
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.redAccent),
              title: const Text(
                "Hapus Bacaan",
                style: TextStyle(color: Colors.white),
              ),
              onTap: () async {
                Navigator.pop(context);
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DeletePage(book: book.toJson()),
                  ),
                );
                if (result == true) setState(() {});
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Image.asset('assets/logo.png', width: 120)],
            ),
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
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white.withOpacity(0.6),
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: 'Outfit',
            ),
            tabs: const [
              Tab(text: "E-Book"),
              Tab(text: "Komik"),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildAdminGrid("EBOOK"), _buildAdminGrid("KOMIK")],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdminGrid(String kategori) {
    return FutureBuilder<List<BacaanModel>>(
      future: BacaanService.getAll(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFA771)),
          );
        }

        // Filter data menggunakan BacaanModel
        final data =
            snapshot.data
                ?.where(
                  (item) =>
                      item.kategori.toUpperCase() == kategori.toUpperCase(),
                )
                .toList() ??
            [];

        if (data.isEmpty) {
          return Center(
            child: Text(
              "Data $kategori Kosong",
              style: const TextStyle(color: Colors.white38),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(25),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.62,
            crossAxisSpacing: 20,
            mainAxisSpacing: 25,
          ),
          itemCount: data.length,
          itemBuilder: (context, index) {
            final book = data[index];
            String convertedCover = _convertDriveUrl(book.cover);

            return Stack(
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
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF5D668E),
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 8,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: convertedCover.isNotEmpty
                                ? Image.network(
                                    convertedCover,
                                    fit: BoxFit.cover,
                                    loadingBuilder:
                                        (context, child, loadingProgress) {
                                          if (loadingProgress == null)
                                            return child;
                                          return const Center(
                                            child: CircularProgressIndicator(
                                              color: Colors.white24,
                                              strokeWidth: 2,
                                            ),
                                          );
                                        },
                                    errorBuilder: (c, e, s) => const Center(
                                      child: Icon(
                                        Icons.broken_image,
                                        color: Colors.white24,
                                        size: 40,
                                      ),
                                    ),
                                  )
                                : const Center(
                                    child: Icon(
                                      Icons.book,
                                      color: Colors.white24,
                                      size: 40,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        book.judul,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'Outfit',
                          fontSize: 14,
                        ),
                        maxLines: 2,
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
                  ),
                ),
                // Tombol Settings Admin
                Positioned(
                  top: 5,
                  right: 5,
                  child: GestureDetector(
                    onTap: () => _showActionPopup(book),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFA771),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.settings,
                        size: 18,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
