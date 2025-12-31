import 'dart:convert';
import 'dart:io';

class FishRecord {
  final String lokasi;
  final String nelayan;
  final String jenisIkan;
  final double berat;
  final int harga;
  final File? foto;

  FishRecord({
    required this.lokasi,
    required this.nelayan,
    required this.jenisIkan,
    required this.berat,
    required this.harga,
    this.foto,
  });

  Map<String, dynamic> toJson() {
    return {
      'lokasi': lokasi,
      'nelayan': nelayan,
      'jenisIkan': jenisIkan,
      'berat': berat,
      'harga': harga,
      'foto': foto != null ? base64Encode(foto!.readAsBytesSync()) : null,
    };
  }

  factory FishRecord.fromJson(Map<String, dynamic> json) {
    return FishRecord(
      lokasi: json['lokasi'],
      nelayan: json['nelayan'],
      jenisIkan: json['jenisIkan'],
      berat: (json['berat'] as num).toDouble(),
      harga: json['harga'],
      foto: null, // Hanya untuk simplicity, foto diambil lokal
    );
  }
}
