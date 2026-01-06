class HistoryModel {
  final int historyId;
  final String judul;
  final String tanggalDibaca;
  final int durasiBaca;

  HistoryModel({
    required this.historyId,
    required this.judul,
    required this.tanggalDibaca,
    required this.durasiBaca,
  });

  factory HistoryModel.fromJson(Map<String, dynamic> json) {
    return HistoryModel(
      historyId: json['history_id'],
      judul: json['bacaan']['judul'],
      tanggalDibaca: json['tanggal_dibaca'],
      durasiBaca: json['durasi_baca'],
    );
  }
}
