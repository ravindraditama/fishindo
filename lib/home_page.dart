import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'models/fish_record.dart';
import 'pages/summary_page.dart';
import 'services/fishindo_service.dart'; // ✅ pakai FishindoService

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedFish;
  File? imageFile;

  final TextEditingController locationController = TextEditingController();
  final TextEditingController fishermanController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final ImagePicker picker = ImagePicker();

  final List<String> fishList = [
    'Ikan Kakap',
    'Ikan Kerapu',
    'Ikan Tenggiri',
  ];

  int dummyPrice = 125000;
  List<FishRecord> records = [];

  bool get isFormValid =>
      selectedFish != null &&
      locationController.text.isNotEmpty &&
      fishermanController.text.isNotEmpty;

  // Ambil foto
  Future<void> takePhoto() async {
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        imageFile = File(photo.path);
      });
    }
  }

  // Simpan data ke list dan kirim ke Laravel
  Future<void> saveData() async {
    if (!isFormValid) return;

    FishRecord record = FishRecord(
      lokasi: locationController.text,
      nelayan: fishermanController.text,
      jenisIkan: selectedFish!,
      berat: 1.0,
      harga: dummyPrice,
      foto: imageFile,
    );

    try {
      await FishindoService.saveFish(record.toJson()); // ✅ pakai FishindoService

      setState(() {
        records.add(record);
        locationController.clear();
        fishermanController.clear();
        priceController.clear();
        selectedFish = null;
        imageFile = null;
        dummyPrice = 0;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data terkirim ke server')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal kirim data: $e')),
      );
    }
  }

  // Navigasi ke summary page
  void goToSummaryPage() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryPage(records: records),
      ),
    );
  }

  void deleteRecord(int index) {
    setState(() {
      records.removeAt(index);
    });
  }

  void editRecord(int index) {
    FishRecord record = records[index];

    locationController.text = record.lokasi;
    fishermanController.text = record.nelayan;
    selectedFish = record.jenisIkan;
    priceController.text = record.harga.toString();
    imageFile = record.foto;

    // Hapus record lama supaya update saat simpan
    setState(() {
      records.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FISHINDO')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buildLocationInput(),
              const SizedBox(height: 12),
              buildFishermanInput(),
              const SizedBox(height: 12),
              buildFishDropdown(),
              const SizedBox(height: 12),
              buildCameraButton(),
              const SizedBox(height: 12),
              buildPriceInput(),
              const SizedBox(height: 12),
              buildSaveButton(),
              const SizedBox(height: 12),
              buildGoToSummaryButton(),
              const SizedBox(height: 12),
              buildSendToLaravelButton(),
              const SizedBox(height: 20),
              buildRecordsList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildLocationInput() {
    return TextField(
      controller: locationController,
      decoration: const InputDecoration(
        labelText: 'Lokasi Nelayan',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget buildFishermanInput() {
    return TextField(
      controller: fishermanController,
      decoration: const InputDecoration(
        labelText: 'Nama Nelayan',
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget buildFishDropdown() {
    return DropdownButtonFormField<String>(
      value: selectedFish,
      decoration: const InputDecoration(
        labelText: 'Jenis Ikan',
        border: OutlineInputBorder(),
      ),
      items: fishList
          .map((fish) => DropdownMenuItem(value: fish, child: Text(fish)))
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedFish = value;
        });
      },
    );
  }

  Widget buildCameraButton() {
    return ElevatedButton(
      onPressed: isFormValid ? takePhoto : null,
      child: const Text('Mulai Foto', style: TextStyle(fontSize: 16)),
    );
  }

  Widget buildPriceInput() {
    return TextField(
      controller: priceController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Harga Manual (jika OCR gagal)',
        border: OutlineInputBorder(),
      ),
      onChanged: (value) {
        setState(() {
          if (value.isNotEmpty) {
            dummyPrice = int.tryParse(value) ?? dummyPrice;
          }
        });
      },
    );
  }

  Widget buildSaveButton() {
    return ElevatedButton(
      onPressed: saveData,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: const Text('SIMPAN DATA', style: TextStyle(fontSize: 16)),
    );
  }

  Widget buildGoToSummaryButton() {
    return ElevatedButton(
      onPressed: goToSummaryPage,
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: const Text('Lihat Summary', style: TextStyle(fontSize: 16)),
    );
  }

  Widget buildSendToLaravelButton() {
    return ElevatedButton(
      onPressed: () async {
        if (isFormValid && imageFile != null) {
          FishRecord record = FishRecord(
            lokasi: locationController.text,
            nelayan: fishermanController.text,
            jenisIkan: selectedFish!,
            berat: 1.0,
            harga: dummyPrice,
            foto: imageFile,
          );

          try {
            await FishindoService.saveFish(record.toJson()); // ✅ fix service
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Data terkirim ke server')),
            );
          } catch (e) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: $e')),
            );
          }
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Form belum lengkap atau foto belum diambil')),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14),
      ),
      child: const Text('Kirim ke Laravel', style: TextStyle(fontSize: 16)),
    );
  }

  Widget buildRecordsList() {
    if (records.isEmpty) return const Text('Belum ada data');

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: records.length,
      itemBuilder: (context, index) {
        final record = records[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: record.foto != null
                ? Image.file(record.foto!, width: 50, height: 50, fit: BoxFit.cover)
                : const Icon(Icons.image),
            title: Text(record.jenisIkan),
            subtitle: Text('Nelayan: ${record.nelayan}\nHarga: Rp ${record.harga}'),
            isThreeLine: true,
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.orange),
                  onPressed: () => editRecord(index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => deleteRecord(index),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
