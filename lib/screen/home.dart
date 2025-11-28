import 'package:flutter/material.dart';

class HomeGuest extends StatefulWidget {
  const HomeGuest({super.key});

  @override
  State<HomeGuest> createState() => _HomeGuestState();
}

class _HomeGuestState extends State<HomeGuest>
    with SingleTickerProviderStateMixin {
  int currentIndex = 0;
  late TabController tabController;

  // contoh data favorit (id sederhana)
  List<int> bookmarkedEbook = [1, 2];
  List<int> bookmarkedJurnal = [1];
  List<int> bookmarkedArtikel = [];

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  void toggleBookmarkEbook(int id) {
    setState(() {
      if (bookmarkedEbook.contains(id)) {
        bookmarkedEbook.remove(id);
      } else {
        bookmarkedEbook.add(id);
      }
    });
  }

  void toggleBookmarkJurnal(int id) {
    setState(() {
      if (bookmarkedJurnal.contains(id)) {
        bookmarkedJurnal.remove(id);
      } else {
        bookmarkedJurnal.add(id);
      }
    });
  }

  void toggleBookmarkArtikel(int id) {
    setState(() {
      if (bookmarkedArtikel.contains(id)) {
        bookmarkedArtikel.remove(id);
      } else {
        bookmarkedArtikel.add(id);
      }
    });
  }

  // helper untuk konfirmasi penghapusan
  Future<void> _confirmDelete({
    required BuildContext context,
    required VoidCallback onDelete,
  }) async {
    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFF1A224A),
        title: const Text("Hapus Bookmark?", style: TextStyle(color: Colors.white)),
        content: const Text(
          "Apakah kamu yakin ingin menghapus dari Bookmark?",
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Batal", style: TextStyle(color: Colors.white)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Hapus", style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );

    if (res == true) onDelete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF141F47),

      body: IndexedStack(
        index: currentIndex,
        children: [homePage(), bookmarkPage(), profilePage()],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF1A224A),
        selectedItemColor: const Color(0xfff5b987),
        unselectedItemColor: Colors.white60,
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home, size: 28), label: "Beranda"),
          BottomNavigationBarItem(icon: Icon(Icons.bookmark, size: 26), label: "BookMark"),
          BottomNavigationBarItem(icon: Icon(Icons.person, size: 28), label: "Profile"),
        ],
      ),
    );
  }

  // =========================== HOME PAGE =============================
  Widget homePage() {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(children: [Image.asset("assets/logo.png", width: 140)]),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFF2F355B),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Cari Judul Bacaan...",
                        hintStyle: TextStyle(
                            color: Colors.white.withOpacity(0.45), fontSize: 13),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  Icon(Icons.search, color: Colors.white.withOpacity(0.5), size: 22),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          TabBar(
            controller: tabController,
            indicatorColor: const Color(0xfff5b987),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: const [Tab(text: "E-Book"), Tab(text: "Jurnal"), Tab(text: "Artikel")],
          ),
          const SizedBox(height: 15),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [ebookGrid(false), jurnalList(false), artikelList(false)],
            ),
          ),
        ],
      ),
    );
  }

  // ========================= BOOKMARK PAGE ===========================
  Widget bookmarkPage() {
    return SafeArea(
      child: Column(
        children: [
          const SizedBox(height: 15),
          const Text(
            "BookMark",
            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          TabBar(
            controller: tabController,
            indicatorColor: const Color(0xfff5b987),
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white54,
            tabs: const [Tab(text: "E-Book"), Tab(text: "Jurnal"), Tab(text: "Artikel")],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: [ebookGrid(true), jurnalList(true), artikelList(true)],
            ),
          ),
        ],
      ),
    );
  }
  // ========================= PROFILE PAGE ===========================
Widget profilePage() {
  return SafeArea(
    child: Column(
      children: [
        const SizedBox(height: 15),
        const Padding(
          padding: EdgeInsets.only(left: 16),
        ),
        const SizedBox(height: 20),
        /// Profile Card Header
        Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF3D4267),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF7378A6),
                      border: Border.all(
                        color: const Color(0xFF8A8FBF),
                        width: 3,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Text(
                    "Username",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),

              /// Divider garis
              Container(
                height: 2,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFD09F83),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),

        const SizedBox(height: 15),

        /// Menu List
        Expanded(
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 16),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: const Color(0xFF3D4267),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              children: [
                _menuItem(Icons.history, "Riwayat Bacaan", () {}),
                _menuItem(Icons.privacy_tip, "Kebijakan Pengguna dan Privasi", () {}),
                _menuItem(Icons.info_outline, "Tentang Aplikasi", () {}),
                _menuItem(Icons.logout, "Logout", () {}),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

/// Component menu
Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.white.withOpacity(0.8)),
        ],
      ),
    ),
  );
}

  // ================= GRID EBOOK ==================
  Widget ebookGrid(bool isFavPage) {
    List<int> data = isFavPage ? bookmarkedEbook : [1, 2, 3, 4];

    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      itemCount: data.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 25,
        crossAxisSpacing: 22,
        childAspectRatio: 0.60,
      ),
      itemBuilder: (_, i) {
        int id = data[i];
        bool fav = bookmarkedEbook.contains(id);

        return Stack(
          children: [
            Column(
              children: [
                Container(
                  height: 215,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                const SizedBox(height: 8),
                Text("Judul E-Book $id",
                    style: const TextStyle(color: Colors.white, fontSize: 13)),
              ],
            ),

            // bookmark / delete button
            Positioned(
              right: 8,
              top: 8,
              child: GestureDetector(
                onTap: () {
                  if (isFavPage) {
                    // konfirmasi hapus
                    _confirmDelete(
                      context: context,
                      onDelete: () => setState(() => bookmarkedEbook.remove(id)),
                    );
                  } else {
                    toggleBookmarkEbook(id);
                    // optional: langsung pindah ke tab bookmark jika ingin
                    // setState(() => currentIndex = 1);
                  }
                },
                child: Icon(
                  isFavPage ? Icons.delete : (fav ? Icons.bookmark : Icons.bookmark_border),
                  size: 28,
                  color: fav ? Colors.amber : Colors.white70,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // ================= LIST JURNAL ==================
  Widget jurnalList(bool isFavPage) {
    List<int> data = isFavPage ? bookmarkedJurnal : [1, 2, 3];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: data.length,
      itemBuilder: (_, i) {
        int id = data[i];
        bool fav = bookmarkedJurnal.contains(id);

        return Container(
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF2F355B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Judul Jurnal $id",
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text("Upload: 20-10-2025",
                          style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6))),
                    ]),
              ),

              GestureDetector(
                onTap: () {
                  if (isFavPage) {
                    _confirmDelete(
                      context: context,
                      onDelete: () => setState(() => bookmarkedJurnal.remove(id)),
                    );
                  } else {
                    toggleBookmarkJurnal(id);
                  }
                },
                child: Icon(
                  isFavPage ? Icons.delete : (fav ? Icons.bookmark : Icons.bookmark_border),
                  size: 25,
                  color: fav ? Colors.amber : Colors.white70,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // ================= LIST ARTIKEL ==================
  Widget artikelList(bool isFavPage) {
    List<int> data = isFavPage ? bookmarkedArtikel : [1, 2, 3];

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: data.length,
      itemBuilder: (_, i) {
        int id = data[i];
        bool fav = bookmarkedArtikel.contains(id);

        return Container(
          margin: const EdgeInsets.only(bottom: 18),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF2F355B),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Judul Artikel $id",
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text("Upload: 01-10-2025",
                          style: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.6))),
                    ]),
              ),

              GestureDetector(
                onTap: () {
                  if (isFavPage) {
                    _confirmDelete(
                      context: context,
                      onDelete: () => setState(() => bookmarkedArtikel.remove(id)),
                    );
                  } else {
                    toggleBookmarkArtikel(id);
                  }
                },
                child: Icon(
                  isFavPage ? Icons.delete : (fav ? Icons.bookmark : Icons.bookmark_border),
                  size: 25,
                  color: fav ? Colors.amber : Colors.white70,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


