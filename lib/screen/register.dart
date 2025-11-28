import 'package:flutter/material.dart';
import 'login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// BACKGROUND IMAGE
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/Bg.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// DARK OVERLAY BIAR TEKS LEBIH KEBACA
          Container(
            color: Colors.black.withOpacity(0.35),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.82, // lebih kecil
                  padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 22),
                  decoration: BoxDecoration(
                    color: const Color(0xFF141F47).withOpacity(0.85), // NAVY TRANSPARANT
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        "Registrasi Akun Baru",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // ACCENT LINE
                      Container(
                        height: 3,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Color(0xfff5b987),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Username
                      _buildTextField(
                        title: "Username",
                        hint: "Username",
                      ),
                      const SizedBox(height: 18),

                      // Email
                      _buildTextField(
                        title: "Alamat Email",
                        hint: "Alamat Email",
                      ),
                      const SizedBox(height: 18),

                      // Password
                      _buildTextField(
                        title: "Password",
                        hint: "Password",
                        isPassword: true,
                        hideText: hidePassword,
                        onToggle: () {
                          setState(() => hidePassword = !hidePassword);
                        },
                      ),
                      const SizedBox(height: 18),

                      // Confirm Password
                      _buildTextField(
                        title: "Ulangi Password",
                        hint: "Password",
                        isPassword: true,
                        hideText: hideConfirmPassword,
                        onToggle: () {
                          setState(() => hideConfirmPassword = !hideConfirmPassword);
                        },
                      ),

                      const SizedBox(height: 32),

                      // REGISTER BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xfff5b987),
                              width: 2,
                            ),
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            "Register",
                            style: TextStyle(
                              fontSize: 15,
                              color: Color(0xfff5b987),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 25),

                      Divider(
                        thickness: 1,
                        color: Colors.white.withOpacity(0.25),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Sudah punya akun? langsung masuk",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xfff5b987),
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const LoginPage()),
                            );
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // TEXTFIELD COMPONENT
  Widget _buildTextField({
    required String title,
    required String hint,
    bool isPassword = false,
    bool hideText = false,
    VoidCallback? onToggle,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white.withOpacity(0.75),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF2F355B),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  obscureText: isPassword ? hideText : false,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: hint,
                    hintStyle: TextStyle(
                      color: Colors.white.withOpacity(0.45),
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              if (isPassword)
                GestureDetector(
                  onTap: onToggle,
                  child: Icon(
                    hideText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.white.withOpacity(0.6),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
