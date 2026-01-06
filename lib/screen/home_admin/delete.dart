import 'package:flutter/material.dart';
import '../../services/bacaan_service.dart';

class DeletePage extends StatefulWidget {
  // Menggunakan Map<String, dynamic> karena dikirim via book.toJson() dari AdminPage
  final Map<String, dynamic> book; 
  const DeletePage({super.key, required this.book});

  @override
  State<DeletePage> createState() => _DeletePageState();
}

class _DeletePageState extends State<DeletePage> {
  bool _isDeleting = false;

  void _handleDelete() async {
    setState(() => _isDeleting = true);
    try {
      // Pastikan ID diambil dari key yang tepat (snake_case sesuai model.toJson)
      final int idToDelete = widget.book['bacaan_id'];
      
      // BacaanService.delete sekarang mengembalikan Future<bool>
      bool success = await BacaanService.delete(idToDelete);
      
      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Data berhasil dihapus selamanya"),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
            ),
          );
          // Berikan sinyal 'true' agar halaman Admin melakukan refresh data
          Navigator.pop(context, true); 
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Gagal menghapus data. Silakan coba lagi."),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Terjadi kesalahan: $e"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF3F466E),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  )
                ],
                border: const Border(
                  top: BorderSide(color: Color(0xFFFFA771), width: 4),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.warning_amber_rounded, 
                    color: Color(0xFFFFA771), 
                    size: 80
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Konfirmasi Hapus",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'Outfit',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Apakah Anda yakin ingin menghapus '${widget.book['judul']}'? Tindakan ini tidak dapat dibatalkan.",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontFamily: 'Outfit',
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      // Tombol Batal
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _isDeleting ? null : () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFFFA771)),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                            ),
                          ),
                          child: const Text(
                            "Batal", 
                            style: TextStyle(
                              color: Colors.white, 
                              fontFamily: 'Outfit',
                              fontWeight: FontWeight.w600
                            )
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Tombol Hapus
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _isDeleting ? null : _handleDelete,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFA771),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)
                            ),
                          ),
                          child: _isDeleting
                              ? const SizedBox(
                                  height: 20, 
                                  width: 20, 
                                  child: CircularProgressIndicator(
                                    color: Colors.black, 
                                    strokeWidth: 2
                                  )
                                )
                              : const Text(
                                  "Hapus",
                                  style: TextStyle(
                                    color: Colors.black, 
                                    fontWeight: FontWeight.bold, 
                                    fontFamily: 'Outfit'
                                  ),
                                ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}