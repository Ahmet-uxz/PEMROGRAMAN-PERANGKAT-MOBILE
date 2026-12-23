import 'package:flutter/material.dart';
import '../../data/repositories/soal_repository.dart';
import '../kuis/kuis_screen.dart';

class KategoriScreen extends StatelessWidget {
  const KategoriScreen({super.key});

  final List<Map<String, dynamic>> kategori = const [
    {
      'nama': 'Fakultas',
      'ikon': Icons.school,
      'warna': Colors.blue,
    },
    {
      'nama': 'Fasilitas',
      'ikon': Icons.apartment,
      'warna': Colors.orange,
    },
    {
      'nama': 'Sejarah',
      'ikon': Icons.history_edu,
      'warna': Colors.purple,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text(
          'NusaKuis',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            const Text(
              'Selamat Datang!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Uji pengetahuanmu tentang Universitas Nusa Putra.',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            const SizedBox(height: 30),
            const Text(
              'Pilih Kategori Kuis',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                itemCount: kategori.length,
                itemBuilder: (context, index) {
                  final item = kategori[index];
                  final nama = item['nama'] as String;
                  final ikon = item['ikon'] as IconData;
                  final warna = item['warna'] as Color;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 15),
                    elevation: 2,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Hero(
                        tag: 'kategori_$nama',
                        child: CircleAvatar(
                          radius: 27,
                          backgroundColor: warna.withOpacity(0.15),
                          child: Icon(
                            ikon,
                            color: warna,
                            size: 30,
                          ),
                        ),
                      ),
                      title: Text(
                        nama,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 17,
                        ),
                      ),
                      subtitle: const Text('Mulai kerjakan kuis'),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        final soal = SoalRepository.getSoal(nama);

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => KuisScreen(
                              kategori: nama,
                              ikon: ikon,
                              warna: warna,
                              daftarSoal: soal,
                            ),
                          ),
                        );
                      },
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