import '../../domain/models/soal.dart';

class SoalRepository {
  static List<Soal> getSoal(String kategori) {
    final semuaSoal = <Soal>[
      Soal(
        id: 1,
        kategori: 'Fakultas',
        pertanyaan: 'Apa kepanjangan dari NPU?',
        pilihan: [
          'Nusa Putra University',
          'National Public University',
          'Nusa Pendidikan Utama',
          'Nasional Putra Utama',
        ],
        jawabanBenar: 'Nusa Putra University',
      ),
      Soal(
        id: 2,
        kategori: 'Fakultas',
        pertanyaan: 'Program studi yang mempelajari pembuatan perangkat lunak adalah?',
        pilihan: [
          'Teknik Informatika',
          'Akuntansi',
          'Manajemen',
          'Ilmu Hukum',
        ],
        jawabanBenar: 'Teknik Informatika',
      ),
      Soal(
        id: 3,
        kategori: 'Fasilitas',
        pertanyaan: 'Tempat mahasiswa membaca dan meminjam buku disebut?',
        pilihan: [
          'Laboratorium',
          'Perpustakaan',
          'Kantin',
          'Aula',
        ],
        jawabanBenar: 'Perpustakaan',
      ),
      Soal(
        id: 4,
        kategori: 'Fasilitas',
        pertanyaan: 'Tempat yang digunakan untuk kegiatan praktikum komputer adalah?',
        pilihan: [
          'Kantin',
          'Lapangan',
          'Laboratorium Komputer',
          'Perpustakaan',
        ],
        jawabanBenar: 'Laboratorium Komputer',
      ),
      Soal(
        id: 5,
        kategori: 'Sejarah',
        pertanyaan: 'Apa nama perguruan tinggi yang menjadi tema kuis ini?',
        pilihan: [
          'Universitas Nusa Putra',
          'Universitas Indonesia',
          'Universitas Padjadjaran',
          'Institut Teknologi Bandung',
        ],
        jawabanBenar: 'Universitas Nusa Putra',
      ),
      Soal(
        id: 6,
        kategori: 'Sejarah',
        pertanyaan: 'Universitas Nusa Putra berada di kota mana?',
        pilihan: [
          'Bandung',
          'Bogor',
          'Sukabumi',
          'Jakarta',
        ],
        jawabanBenar: 'Sukabumi',
      ),
    ];

    return semuaSoal
        .where((soal) => soal.kategori == kategori)
        .toList();
  }
}