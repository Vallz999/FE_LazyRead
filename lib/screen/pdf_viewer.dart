import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

// --- CONDITIONAL IMPORT ---
// Mengarahkan ke file yang tepat berdasarkan platform (Web vs Mobile)
import 'web_helper_stub.dart' 
    if (dart.library.js_util) 'web_helper_web.dart' as web_helper;

class PDFViewerPage extends StatefulWidget {
  final String url;
  final String judul;
  const PDFViewerPage({super.key, required this.url, required this.judul});

  @override
  State<PDFViewerPage> createState() => _PDFViewerPageState();
}

class _PDFViewerPageState extends State<PDFViewerPage> {
  late String webUrl;
  late String mobileUrl;
  late String viewId;

  @override
  void initState() {
    super.initState();
    _prepareUrls();
    
    // ID Unik untuk IFrame Web
    viewId = 'pdf-view-${widget.url.hashCode}';

    if (kIsWeb) {
      // Registrasi IFrame via Helper (Hanya dieksekusi di Browser)
      web_helper.registerWebViewWeb(viewId, webUrl);
    }
  }

  void _prepareUrls() {
    // Regex untuk mengambil ID File Google Drive
    final regExp = RegExp(r"(?:id=|\/d\/)([a-zA-Z0-9_-]{25,})");
    final match = regExp.firstMatch(widget.url);

    if (match != null) {
      String fileId = match.group(1)!;
      
      // WEB: Gunakan /preview agar tampil di IFrame tanpa download otomatis
      webUrl = "https://drive.google.com/file/d/$fileId/preview";
      
      // MOBILE: Gunakan format docs.google.com agar lebih stabil melewati filter Google
      mobileUrl = "https://docs.google.com/uc?id=$fileId&export=download";
    } else {
      // Jika bukan link Google Drive, gunakan URL asli apa adanya
      webUrl = widget.url;
      mobileUrl = widget.url;
    }
  }

  Future<void> _launchBrowser() async {
    final Uri url = Uri.parse(widget.url);
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal membuka browser")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF14172B),
      appBar: AppBar(
        // Tombol Back Otomatis Berwarna Putih
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          widget.judul, 
          style: const TextStyle(
            color: Colors.white, 
            fontSize: 16,
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w600,
          )
        ),
        backgroundColor: const Color(0xFF1D213F),
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.open_in_browser),
            onPressed: _launchBrowser,
            tooltip: "Buka di Browser Luar",
          )
        ],
      ),
      // Memilih tampilan berdasarkan Platform
      body: kIsWeb ? _buildWebView() : _buildMobileView(),
    );
  }

  // TAMPILAN UNTUK ANDROID (Syncfusion)
  Widget _buildMobileView() {
    return SfPdfViewer.network(
      mobileUrl,
      // User-Agent membantu library melewati proteksi bot Google Drive
      headers: {
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36",
      },
      onDocumentLoadFailed: (details) {
        // Log error untuk debug di terminal
        debugPrint("Gagal memuat PDF: ${details.description}");
        
        // Tampilkan pesan error ke user jika gagal
        if (mounted) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              backgroundColor: const Color(0xFF1D213F),
              title: const Text("Gagal Memuat", style: TextStyle(color: Colors.white)),
              content: Text(
                "Dokumen tidak dapat dibuka langsung. Ini bisa terjadi karena ukuran file terlalu besar atau masalah koneksi.",
                style: TextStyle(color: Colors.white.withOpacity(0.7)),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Tutup", style: TextStyle(color: Color(0xFFFFA771))),
                ),
                ElevatedButton(
                  onPressed: _launchBrowser,
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFA771)),
                  child: const Text("Buka di Browser", style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
          );
        }
      },
    );
  }

  // TAMPILAN UNTUK WEB (IFrame)
  Widget _buildWebView() {
    return HtmlElementView(
      viewType: viewId,
    );
  }
}