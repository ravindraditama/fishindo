import 'package:flutter/material.dart';
import '../models/fish_record.dart';

class SummaryPage extends StatefulWidget {
  final List<FishRecord> records;

  const SummaryPage({super.key, required this.records});

  @override
  State<SummaryPage> createState() => _SummaryPageState();
}

class _SummaryPageState extends State<SummaryPage> {
  Map<String, bool> expanded = {};

  Map<String, List<FishRecord>> get groupedRecords {
    Map<String, List<FishRecord>> map = {};
    for (var r in widget.records) {
      if (!map.containsKey(r.jenisIkan)) {
        map[r.jenisIkan] = [];
      }
      map[r.jenisIkan]!.add(r);
    }
    return map;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Summary Page')),
      body: groupedRecords.isEmpty
          ? const Center(child: Text('Belum ada data'))
          : ListView(
              padding: const EdgeInsets.all(12),
              children: groupedRecords.entries.map((entry) {
                String jenis = entry.key;
                List<FishRecord> list = entry.value;

                int totalHarga = list.fold(0, (sum, r) => sum + r.harga);
                double totalBerat = list.fold(0, (sum, r) => sum + r.berat);
                int totalTransaksi = list.length;

                bool isExpanded = expanded[jenis] ?? false;

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(jenis,
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18)),
                        subtitle: Text(
                            'Total Transaksi: $totalTransaksi\nTotal Berat: ${totalBerat.toStringAsFixed(2)} kg\nTotal Harga: Rp $totalHarga'),
                        trailing: IconButton(
                          icon: Icon(
                            isExpanded
                                ? Icons.keyboard_arrow_up
                                : Icons.keyboard_arrow_down,
                          ),
                          onPressed: () {
                            setState(() {
                              expanded[jenis] = !isExpanded;
                            });
                          },
                        ),
                      ),
                      if (isExpanded) const Divider(),
                      if (isExpanded)
                        Column(
                          children: list.map((r) {
                            return ListTile(
                              leading: r.foto != null
                                  ? Image.file(r.foto!,
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover)
                                  : const Icon(Icons.image),
                              title: Text(
                                  '${r.lokasi}, ${r.nelayan}, ${r.berat} kg'),
                              subtitle: Text('Harga: Rp ${r.harga}'),
                            );
                          }).toList(),
                        ),
                    ],
                  ),
                );
              }).toList(),
            ),
    );
  }
}
