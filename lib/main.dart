import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Kampus',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const WorkshopScreen(),
    );
  }
}

class WorkshopScreen extends StatelessWidget {
  const WorkshopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ✅ Widget 1: AppBar
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Workshop Kampus',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      // ✅ Widget 2: ListView (scrollable)
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildWorkshopCard(
            context,
            judul: 'Workshop Flutter Dasar',
            tanggal: '15 Mei 2025',
            lokasi: 'Gedung A, Lab 2',
            kuota: '30 peserta',
          ),
          const SizedBox(height: 16),
          _buildWorkshopCard(
            context,
            judul: 'Workshop UI/UX Design',
            tanggal: '22 Mei 2025',
            lokasi: 'Gedung B, Ruang 3',
            kuota: '25 peserta',
          ),
          const SizedBox(height: 16),
          _buildWorkshopCard(
            context,
            judul: 'Workshop Git & GitHub',
            tanggal: '29 Mei 2025',
            lokasi: 'Lab Komputer, Lt. 2',
            kuota: '40 peserta',
          ),
        ],
      ),
    );
  }

  // ✅ Widget 3: Card — fungsi pembuat kartu workshop
  Widget _buildWorkshopCard(
    BuildContext context, {
    required String judul,
    required String tanggal,
    required String lokasi,
    required String kuota,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),

        // ✅ Widget 4: Column — susun isi kartu secara vertikal
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Judul Workshop
            Text(
              judul,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 12),

            // ✅ Widget 5: Row — Tanggal
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  tanggal,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row — Lokasi
            Row(
              children: [
                const Icon(Icons.location_on, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  lokasi,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Row — Kuota
            Row(
              children: [
                const Icon(Icons.people, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  'Kuota: $kuota',
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ✅ Widget 6: ElevatedButton — Tombol Daftar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Berhasil daftar: $judul'),
                      backgroundColor: Colors.green,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Daftar Sekarang',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
