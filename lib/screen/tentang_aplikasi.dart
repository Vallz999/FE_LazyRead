import 'package:flutter/material.dart';

class InfoAplikasiPage extends StatelessWidget {
  const InfoAplikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1E2341),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // BACK BUTTON + TITLE
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Tentang Aplikasi",
                    style: TextStyle(color: Colors.white, fontSize: 15),
                  )
                ],
              ),

              const SizedBox(height: 30),

              // TITLE
              const Text(
                "Info Aplikasi",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              // LINE
              Container(
                height: 2,
                width: double.infinity,
                color: const Color(0xFFE1B492),
              ),

              const SizedBox(height: 25),

              // CONTENT BOX
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3A3E5C),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const SingleChildScrollView(
                    child: Text(
                      "Lazy Read adalah aplikasi yang dirancang untuk membantu "
                      "pengguna memahami berbagai informasi dengan cara yang "
                      "lebih cepat, ringkas, dan efisien. Aplikasi ini fokus "
                      "menyederhanakan konten panjang seperti jurnal, bahan "
                      "pembelajaran, artikel, maupun dokumen akademik sehingga "
                      "lebih mudah dipahami.\n\n"
                      "Dengan tampilan yang sederhana dan intuitif, Lazy Read "
                      "ditujukan untuk memberikan pengalaman membaca yang lebih "
                      "nyaman. Setiap fitur didesain agar mudah diakses dan dapat "
                      "memberikan hasil yang relevan tanpa membuat pengguna merasa "
                      "terbebani oleh informasi yang terlalu panjang.\n\n"
                      "Aplikasi ini akan terus dikembangkan untuk memberikan "
                      "fitur tambahan di masa mendatang agar dapat membantu "
                      "pengguna dalam aktivitas belajar maupun pekerjaan sehari-hari.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        height: 1.55,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
