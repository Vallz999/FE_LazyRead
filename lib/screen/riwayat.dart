import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart'; // Tambahkan ini untuk lokalisasi bahasa
import '../services/history_service.dart';
import 'detail.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  @override
  void initState() {
    super.initState();
    // Inisialisasi format tanggal bahasa Indonesia
    initializeDateFormatting('id', null);
  }

  Future<void> _refreshData() async {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Riwayat Bacaan",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        color: const Color(0xFFFFA771),
        child: FutureBuilder<List<dynamic>>(
          future: HistoryService.getHistory(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Color(0xFFFFA771)),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Error: ${snapshot.error}",
                  style: const TextStyle(color: Colors.white54),
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history_toggle_off, color: Colors.white24, size: 80),
                    SizedBox(height: 10),
                    Text(
                      "Belum ada riwayat bacaan",
                      style: TextStyle(color: Colors.white38, fontFamily: 'Outfit'),
                    ),
                  ],
                ),
              );
            }

            final historyData = snapshot.data!;

            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemCount: historyData.length,
              itemBuilder: (context, index) {
                final item = historyData[index];
                final buku = item['bacaan'];

                // --- LOGIKA WAKTU REAL-TIME WIB ---
                // 1. Parse string ke DateTime dan paksa ke UTC
                // 2. Tambahkan offset 7 jam untuk WIB
                DateTime tanggalRaw = DateTime.parse(item['tanggal_dibaca'])
                    .toUtc()
                    .add(const Duration(hours: 7));
                
                // 3. Format menggunakan locale 'id' agar nama bulan dalam Bahasa Indonesia
                String tanggalFormat = DateFormat('dd MMMM yyyy • HH:mm', 'id')
                    .format(tanggalRaw);

                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3F466E).withOpacity(0.4),
                    borderRadius: BorderRadius.circular(12),
                    border: const Border(
                      left: BorderSide(color: Color(0xFFFFA771), width: 4),
                    ),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFF1D213F),
                      child: Icon(Icons.history, color: Color(0xFFFFA771)),
                    ),
                    title: Text(
                      buku != null ? buku['judul'] : "Judul tidak ditemukan",
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Outfit',
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(
                        "$tanggalFormat WIB", // Menambahkan teks WIB di belakang
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                          fontFamily: 'Outfit',
                        ),
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      color: Colors.white24,
                      size: 14,
                    ),
                    onTap: () {
                      if (buku != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailBacaanPage(
                              bacaanId: buku['bacaan_id'],
                            ),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}