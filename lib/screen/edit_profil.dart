import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../utils/auth_storage.dart';

class EditProfilPage extends StatefulWidget {
  const EditProfilPage({super.key});

  @override
  State<EditProfilPage> createState() => _EditProfilPageState();
}

class _EditProfilPageState extends State<EditProfilPage> {
  final _usernameController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentData();
  }

  void _loadCurrentData() async {
    final user = await AuthStorage.getUser();
    if (user != null) {
      setState(() {
        _usernameController.text = user['username'] ?? "";
      });
    }
  }

  void _handleUpdate() async {
    final String newUsername = _usernameController.text.trim();
    if (newUsername.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Username tidak boleh kosong")),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Memanggil service dan menampung hasil Map (Updated User)
      final Map<String, dynamic> updatedUser = await UserService.updateProfile(newUsername);

      // 2. Mengambil token yang sudah ada di storage
      final String? currentToken = await AuthStorage.getToken();

      if (currentToken != null) {
        // 3. Simpan token lama dengan data user yang baru saja diupdate
        await AuthStorage.saveToken(currentToken, updatedUser);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Profil berhasil diperbarui!")),
          );
          // Berikan nilai true agar halaman profil melakukan refresh
          Navigator.pop(context, true); 
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Gagal memperbarui profil: $e")),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: InkWell(
                onTap: () => Navigator.pop(context),
                child: Row(
                  children: const [
                    Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                    SizedBox(width: 8),
                    Text("Kembali", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF3F466E),
                  borderRadius: BorderRadius.circular(15),
                  border: const Border(top: BorderSide(color: Color(0xFFFFA771), width: 3)),
                ),
                child: Column(
                  children: [
                    const Text("Edit Profil Akun", 
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    TextField(
                      controller: _usernameController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF1D213F),
                        hintText: "Username Baru",
                        hintStyle: const TextStyle(color: Colors.white24),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                        prefixIcon: const Icon(Icons.person_outline, color: Colors.white54),
                      ),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleUpdate,
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFA771)),
                        child: _isLoading
                            ? const CircularProgressIndicator(color: Colors.black)
                            : const Text("SIMPAN PERUBAHAN", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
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