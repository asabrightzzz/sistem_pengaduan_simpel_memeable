import 'package:flutter/material.dart';
import '../models/pengaduan.dart';
import 'daftar_pengaduan_page.dart';

class StatusKasusPage extends StatelessWidget {
  final Pengaduan? pengaduan;

  const StatusKasusPage({super.key, this.pengaduan});

  @override
  Widget build(BuildContext context) {
    if (pengaduan == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Status Kasus")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Laporan belum dipilih."),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DaftarPengaduanPage()),
                  );
                },
                child: const Text("Lihat Daftar Pengaduan"),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Status Kasus")),
      body: SingleChildScrollView(
        child: Card(
          margin: const EdgeInsets.all(20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!pengaduan!.isDikonfirmasi)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 10),
                    color: Colors.orange.shade100,
                    child: const Text(
                      "Pemberitahuan: Laporan belum dikonfirmasi karena petugasnya lagi tidur. Mohon tunggu.",
                      style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                    ),
                  ),

                Text("Nomor Laporan: ${pengaduan!.noLaporan}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const Divider(),
                Text("Nama Pelapor: ${pengaduan!.namaPelapor}"),
                const SizedBox(height: 10),
                Text("Jenis Kriminal: ${pengaduan!.jenisKriminal}"),
                const SizedBox(height: 10),
                Text("Deskripsi: ${pengaduan!.deskripsi}"),
                const SizedBox(height: 10),
                Text("Status: ${pengaduan!.status}",
                    style: const TextStyle(
                        color: Colors.blue, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}