import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Controller untuk menangkap input
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController(); 
  
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  // Definisi Warna agar Konsisten
  static const Color primaryPeach = Color(0xFFF3B482); 
  static const Color cardNavy = Color(0xFF1E2237);     
  static const Color fieldNavy = Color(0xFF323854);

  // Fungsi untuk menampilkan Popup Error dengan Tema yang Sama
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: cardNavy,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          "Peringatan",
          style: TextStyle(color: primaryPeach, fontWeight: FontWeight.bold),
        ),
        content: Text(
          message,
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK", style: TextStyle(color: primaryPeach, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  // Logika Utama Register
  void _handleRegister() async {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    final confirmPassword = _confirmPasswordController.text.trim();

    // 1. Validasi: Tidak boleh ada yang kosong
    if (username.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      _showErrorDialog("Semua kolom wajib diisi!");
      return;
    }

    // 2. Validasi: Username maksimal 30 karakter
    if (username.length > 30) {
      _showErrorDialog("Username tidak boleh lebih dari 30 karakter.");
      return;
    }

    // 3. Validasi: Email harus berakhiran @gmail.com
    if (!email.endsWith('@gmail.com')) {
      _showErrorDialog("Email harus menggunakan domain @gmail.com.");
      return;
    }

    // 4. Validasi: Password harus 12 karakter dan kombinasi huruf & angka
    final passwordRegex = RegExp(r'^(?=.*[a-zA-Z])(?=.*\d).+$');
    if (password.length != 12) {
      _showErrorDialog("Password harus berjumlah tepat 12 karakter.");
      return;
    }
    if (!passwordRegex.hasMatch(password)) {
      _showErrorDialog("Password harus terdiri dari kombinasi huruf dan angka.");
      return;
    }

    // 5. Validasi: Password harus cocok
    if (password != confirmPassword) {
      _showErrorDialog("Password dan Ulangi Password tidak cocok.");
      return;
    }

    // 6. Jika Lolos Validasi, Proses ke Backend
    setState(() => _isLoading = true);
    try {
      await AuthService.register({
        'username': username,
        'email': email,
        'password': password,
        'role': 'MEMBER', 
      });
      
      if (mounted) {
        // Berhasil
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (context) => AlertDialog(
            backgroundColor: cardNavy,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            content: const Text("Registrasi Berhasil! Silahkan Login.", style: TextStyle(color: Colors.white)),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Tutup dialog
                  Navigator.pop(context); // Kembali ke halaman Login
                },
                child: const Text("Ke Halaman Login", style: TextStyle(color: primaryPeach)),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        _showErrorDialog("Registrasi Gagal! Terjadi masalah pada server.");
      }
    }
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/Bg.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(color: Colors.black.withOpacity(0.55)),

          // 2. Main Content
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 45),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 340),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 35),
                    decoration: BoxDecoration(
                      color: cardNavy.withOpacity(0.92),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.4),
                          blurRadius: 25,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Judul
                        Column(
                          children: [
                            const Text(
                              "Registrasi Akun Baru",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Container(
                              width: 140,
                              height: 2.2,
                              decoration: BoxDecoration(
                                color: primaryPeach,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 35),

                        // Input Fields
                        _buildAnimatedField(controller: _usernameController, label: "Username"),
                        const SizedBox(height: 15),
                        _buildAnimatedField(controller: _emailController, label: "Alamat Email"),
                        const SizedBox(height: 15),
                        _buildAnimatedField(
                          controller: _passwordController, 
                          label: "Password", 
                          isObscure: _obscurePassword,
                          toggleObscure: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                        const SizedBox(height: 15),
                        _buildAnimatedField(
                          controller: _confirmPasswordController, 
                          label: "Ulangi Password", 
                          isObscure: _obscureConfirmPassword,
                          toggleObscure: () => setState(() => _obscureConfirmPassword = !_obscureConfirmPassword),
                        ),
                        
                        const SizedBox(height: 30),

                        // Tombol Register
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: primaryPeach, width: 1.8),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            onPressed: _isLoading ? null : _handleRegister,
                            child: _isLoading 
                              ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(color: primaryPeach, strokeWidth: 2))
                              : const Text("Register", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 25),
                        const Divider(color: Colors.white12, thickness: 1),
                        const SizedBox(height: 20),

                        const Text("Sudah punya akun? langsung masuk", style: TextStyle(color: Colors.white70, fontSize: 12)),
                        const SizedBox(height: 15),

                        // Tombol Ke Login
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryPeach,
                              foregroundColor: Colors.black,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text("Login", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk Input Field (Floating Label Animation)
  Widget _buildAnimatedField({
    required TextEditingController controller,
    required String label,
    bool isObscure = false,
    VoidCallback? toggleObscure,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isObscure,
      style: const TextStyle(color: Colors.white, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white54, fontSize: 13),
        floatingLabelStyle: const TextStyle(color: primaryPeach, fontWeight: FontWeight.bold, fontSize: 15),
        filled: true,
        fillColor: fieldNavy,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        suffixIcon: toggleObscure != null 
          ? IconButton(
              icon: Icon(isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.white54, size: 18),
              onPressed: toggleObscure,
            ) 
          : null,
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryPeach.withOpacity(0.6), width: 1.2),
        ),
        floatingLabelBehavior: FloatingLabelBehavior.auto,
      ),
    );
  }
}