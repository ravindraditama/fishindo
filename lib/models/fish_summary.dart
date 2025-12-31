class FishSummary {
  final String jenisIkan;
  final int totalTransaksi;
  final double totalBerat;
  final int totalHarga;

  FishSummary({
    required this.jenisIkan,
    required this.totalTransaksi,
    required this.totalBerat,
    required this.totalHarga,
  });

  factory FishSummary.fromJson(Map<String, dynamic> json) {
    return FishSummary(
      jenisIkan: json['jenis_ikan'],
      totalTransaksi: json['total_transaksi'],
      totalBerat: (json['total_berat'] as num).toDouble(),
      totalHarga: json['total_harga'],
    );
  }
}
