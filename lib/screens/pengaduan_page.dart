import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/pengaduan.dart';

class PengaduanPage extends StatelessWidget {
  const PengaduanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final namaController = TextEditingController();
    final jenisController = TextEditingController();
    final deskripsiController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Pengaduan"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Pelapor",
              ),
            ),

            TextField(
              controller: jenisController,
              decoration: const InputDecoration(
                labelText: "Jenis Kriminal",
              ),
            ),

            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(
                labelText: "Deskripsi",
              ),
              maxLines: 4,
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                daftarPengaduan.add(
                  Pengaduan(
                    noLaporan: "LP00${daftarPengaduan.length + 1}",
                    namaPelapor: namaController.text,
                    jenisKriminal: jenisController.text,
                    deskripsi: deskripsiController.text,
                    status: "Menunggu Pemeriksaan",
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Pengaduan berhasil ditambahkan"),
                  ),
                );

                Navigator.pop(context);
              },
              child: const Text("Kirim"),
            ),
          ],
        ),
      ),
    );
  }
}