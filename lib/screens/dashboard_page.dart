import 'package:flutter/material.dart';
import 'pengaduan_page.dart';
import 'daftar_pengaduan_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Dashboard SPM")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset('assets/meme_face.png', height: 100, fit: BoxFit.contain),
            const Text(
              "welkam to SPM dari dana hasil korupsi",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Card(
              elevation: 2,
              child: ListTile(
                leading: const Icon(
                  Icons.add_circle_outline,
                  color: Colors.blue,
                ),
                title: const Text("Buat Pengaduan Baru"),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PengaduanPage()),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Card(
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.list_alt, color: Colors.blue),
                title: const Text("Lihat Daftar Pengaduan"),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DaftarPengaduanPage(),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
