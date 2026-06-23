import 'package:flutter/material.dart';
import '../data/dummy_data.dart';
import '../models/pengaduan.dart';
import 'status_kasus_page.dart';

class DaftarPengaduanPage extends StatefulWidget {
  const DaftarPengaduanPage({super.key});

  @override
  State<DaftarPengaduanPage> createState() => _DaftarPengaduanPageState();
}

class _DaftarPengaduanPageState extends State<DaftarPengaduanPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Pengaduan")),
      body: ListView.builder(
        itemCount: daftarPengaduan.length,
        itemBuilder: (context, index) {
          final Pengaduan data = daftarPengaduan[index];

          return ListTile(
            title: Text(data.noLaporan),
            subtitle: Text(data.jenisKriminal),
            trailing: data.isDikonfirmasi
                ? const Icon(Icons.check_circle, color: Colors.green)
                : const Icon(Icons.error_outline, color: Colors.orange),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StatusKasusPage(pengaduan: data)),
              );
            },
          );
        },
      ),
    );
  }
}
