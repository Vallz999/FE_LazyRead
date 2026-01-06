import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../utils/auth_storage.dart';
import 'edit_profil.dart';
import 'riwayat.dart';
import 'kebijakan.dart'; 
import 'tentang_aplikasi.dart';
import 'login.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  String username = "Memuat...";

  @override
  void initState() {
    super.initState();
    _loadProfileData();
  }

  Future<void> _loadProfileData() async {
    final localUser = await AuthStorage.getUser();
    if (localUser != null) {
      _updateUsernameState(localUser['username']);
    }

    try {
      final latestUser = await AuthService.getProfile(); 
      if (latestUser != null) {
        _updateUsernameState(latestUser['username']);
        await AuthStorage.saveUser(latestUser);
      }
    } catch (e) {
      if (localUser == null) {
        setState(() => username = "Pengguna");
      }
    }
  }

  void _updateUsernameState(String? rawName) {
    if (rawName != null && rawName.isNotEmpty) {
      setState(() {
        username = rawName[0].toUpperCase() + rawName.substring(1);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1D213F),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            children: [
              const SizedBox(height: 50),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF3F466E), 
                  borderRadius: BorderRadius.circular(20),
                  border: const Border(top: BorderSide(color: Color(0xFFFFA771), width: 4)),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Halo $username,", style: const TextStyle(color: Colors.white, fontFamily: 'Outfit', fontSize: 24, fontWeight: FontWeight.bold)),
                    const Text("Selamat datang kembali di Lazy Read", style: TextStyle(color: Colors.white54, fontSize: 13)),
                    const Padding(padding: EdgeInsets.symmetric(vertical: 20), child: Divider(color: Colors.white10, thickness: 1)),
                    
                    // TOMBOL EDIT PROFIL DENGAN REFRESH LOGIC
                    _buildMenuItem(Icons.person_outline_rounded, "Edit Profil", () async {
                      final result = await Navigator.push(
                        context, 
                        MaterialPageRoute(builder: (_) => const EditProfilPage())
                      );
                      // Jika result true, berarti ada perubahan data, maka refresh
                      if (result == true) {
                        _loadProfileData();
                      }
                    }),
                    
                    _buildMenuItem(Icons.history_rounded, "Riwayat Bacaan", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RiwayatPage()))),
                    _buildMenuItem(Icons.privacy_tip_outlined, "Kebijakan Privasi", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KebijakanPage()))),
                    _buildMenuItem(Icons.info_outline_rounded, "Tentang Aplikasi", () => Navigator.push(context, MaterialPageRoute(builder: (_) => const InfoAplikasiPage()))),
                    
                    const SizedBox(height: 25),
                    InkWell(
                      onTap: _showLogoutDialog,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                        decoration: BoxDecoration(color: const Color(0xFFFFA771), borderRadius: BorderRadius.circular(12)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Row(
                              children: [
                                Icon(Icons.logout_rounded, color: Colors.black, size: 20),
                                SizedBox(width: 12),
                                Text("Logout dari Akun", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 15)),
                              ],
                            ),
                            Icon(Icons.arrow_forward_ios_rounded, color: Colors.black, size: 16),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Helper Menu Item (Tetap)
  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: const Color(0xFFFFA771), size: 22),
      ),
      title: Text(title, style: const TextStyle(color: Colors.white, fontFamily: 'Outfit', fontSize: 15)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white24, size: 14),
    );
  }

  // Widget Helper Logout Dialog (Tetap)
  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1D213F),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Center(child: Text("Yakin Ingin Logout?", style: TextStyle(color: Color(0xFFFFA771), fontFamily: 'Outfit', fontWeight: FontWeight.bold))),
        content: const Text("Bila anda keluar dari akun, anda harus login kembali untuk mengakses fitur ini.", textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 13)),
        actions: [
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFFFA771))),
                  child: const Text("Batal", style: TextStyle(color: Colors.white)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () async {
                    await AuthService.logout();
                    if (mounted) {
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false);
                    }
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFA771)),
                  child: const Text("Logout", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}