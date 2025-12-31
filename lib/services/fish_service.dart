import '../models/fish_record.dart';
import '../models/fish_summary.dart';

class FishService {
  static List<FishRecord> records = [];

  static void addRecord(FishRecord record) {
    records.add(record);
  }

  static Future<List<FishSummary>> fetchSummary() async {
    await Future.delayed(const Duration(milliseconds: 500));

    Map<String, FishSummary> summaryMap = {};

    for (var r in records) {
      if (summaryMap.containsKey(r.jenisIkan)) {
        var s = summaryMap[r.jenisIkan]!;
        summaryMap[r.jenisIkan] = FishSummary(
          jenisIkan: r.jenisIkan,
          totalTransaksi: s.totalTransaksi + 1,
          totalBerat: s.totalBerat + r.berat,
          totalHarga: s.totalHarga + r.harga,
        );
      } else {
        summaryMap[r.jenisIkan] = FishSummary(
          jenisIkan: r.jenisIkan,
          totalTransaksi: 1,
          totalBerat: r.berat,
          totalHarga: r.harga,
        );
      }
    }

    return summaryMap.values.toList();
  }

  static Future<List<FishRecord>> fetchDetail(String jenisIkan) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return records.where((r) => r.jenisIkan == jenisIkan).toList();
  }
}
