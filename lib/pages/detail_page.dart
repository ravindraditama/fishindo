import 'package:flutter/material.dart';
//import '/models/fish_record.dart';
//import '/services/fish_service.dart';


class DetailPage extends StatelessWidget {
  final String jenisIkan;

  const DetailPage({super.key, required this.jenisIkan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(jenisIkan)),
      body: const Center(
        child: Text('Detail transaksi akan tampil di sini'),
      ),
    );
  }
}
