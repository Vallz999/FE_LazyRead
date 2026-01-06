class BacaanModel {
  final int bacaanId;
  final String judul;
  final String penulis;
  final String kategori;
  final String penerbit;
  final int tahunTerbit;
  final String deskripsi;
  final String sumber;
  final String? cover;

  BacaanModel({
    required this.bacaanId,
    required this.judul,
    required this.penulis,
    required this.kategori,
    required this.penerbit,
    required this.tahunTerbit,
    required this.deskripsi,
    required this.sumber,
    this.cover,
  });

  // Getter untuk mengambil ID file Google Drive dari URL
  String get driveFileId {
    if (cover == null || cover!.isEmpty) return "";
    try {
      final RegExp regExp = RegExp(r"(?:id=|\/d\/)([a-zA-Z0-9_-]+)");
      final match = regExp.firstMatch(cover!);
      return match != null ? match.group(1)! : "";
    } catch (e) {
      return "";
    }
  }

  factory BacaanModel.fromJson(Map<String, dynamic> json) {
    return BacaanModel(
      // Gunakan operator ?? (null-coalescing) untuk memberikan nilai default
      // Ini mencegah "Layar Putih" jika ada field yang kosong di database
      bacaanId: json['bacaan_id'] ?? 0,
      judul: json['judul']?.toString() ?? 'Tanpa Judul',
      penulis: json['penulis']?.toString() ?? 'Anonim',
      // Menangani kategori jika sewaktu-waktu berbentuk Map atau String
      kategori: json['kategori'] is Map
          ? (json['kategori']['nama_kategori'] ?? 'EBOOK')
          : (json['kategori']?.toString() ?? 'EBOOK'),
      penerbit: json['penerbit']?.toString() ?? '-',
      tahunTerbit: int.tryParse(json['tahun_terbit']?.toString() ?? '0') ?? 0,
      deskripsi: json['deskripsi']?.toString() ?? '',
      sumber: json['sumber']?.toString() ?? '',
      cover: json['cover']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bacaan_id': bacaanId,
      'judul': judul,
      'penulis': penulis,
      'kategori': kategori,
      'penerbit': penerbit,
      'tahun_terbit': tahunTerbit,
      'deskripsi': deskripsi,
      'sumber': sumber,
      'cover': cover,
    };
  }
}
