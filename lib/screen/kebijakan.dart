import 'package:flutter/material.dart';

class KebijakanPage extends StatelessWidget {
  const KebijakanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2A2F4F),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // LOGO + TITLE
                Column(
                  children: [
                    Image.asset("assets/logo.png", height: 70),
                    const SizedBox(height: 8),                    
                  ],
                ),
                const SizedBox(height: 25),

                // CARD KONTEN
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22, vertical: 26),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3B4269),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Column(
                        children: [
                          const Text(
                            "KEBIJAKAN PENGGUNA DAN PRIVASI",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: 160,
                            height: 2,
                            color: const Color(0xFFE8C39E),
                          ),
                          const SizedBox(height: 20),

                          Icon(
                            Icons.shield_outlined,
                            size: 45,
                            color: Colors.white.withOpacity(.85),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),

                      // TEKS KEBIJAKAN (PANJANG)
                      const Text(
                        "Dengan menggunakan aplikasi Lazy Read, Anda menyatakan bahwa Anda memahami, menyetujui, dan bersedia mematuhi seluruh ketentuan kebijakan yang berlaku di dalam aplikasi ini. Kebijakan ini dibuat untuk melindungi pengalaman pengguna, menjaga kenyamanan bersama, memastikan keamanan data, serta mendukung terciptanya lingkungan digital yang aman, tertib, dan bertanggung jawab.\n\n"
                        "1. Anda menyetujui bahwa seluruh informasi yang diberikan kepada aplikasi, baik saat pendaftaran maupun selama penggunaan, dapat digunakan untuk mendukung fitur aplikasi seperti rekomendasi bacaan, riwayat aktivitas, personalisasi pengalaman, serta peningkatan layanan.\n\n"
                        "2. Anda memahami bahwa seluruh data pribadi Anda akan dikelola dengan penuh kehati-hatian, menjaga kerahasiaan, dan tidak akan dibagikan kepada pihak ketiga tanpa persetujuan kecuali diwajibkan oleh hukum.\n\n"
                        "3. Anda menyetujui untuk menggunakan aplikasi secara wajar dan tidak melakukan tindakan yang merugikan pengguna lain, termasuk namun tidak terbatas pada penyalahgunaan fitur, manipulasi konten, maupun tindakan yang dapat mengganggu stabilitas aplikasi.\n\n"
                        "4. Anda memahami bahwa kebijakan ini dapat mengalami perubahan sewaktu-waktu. Setiap pembaruan akan dimuat melalui aplikasi atau media resmi lainnya. Dengan tetap menggunakan aplikasi setelah pembaruan tersebut, Anda dianggap telah membaca dan menyetujui isi kebijakan terbaru.\n\n"
                        "Dengan menekan tombol di bawah ini, Anda dinyatakan telah membaca dan memahami seluruh kebijakan yang berlaku dalam aplikasi Lazy Read.",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white,
                          height: 1.45,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // BUTTON KELUAR
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8C39E),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Center(
                        child: Text(
                          "Saya Mengerti Dan Setuju",
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2A2F4F),
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
