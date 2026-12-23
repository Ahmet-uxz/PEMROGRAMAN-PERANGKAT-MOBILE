import 'package:flutter/material.dart';
import '../../domain/models/soal.dart';

class KuisViewModel extends ChangeNotifier {
  final List<Soal> daftarSoal;

  int indexSoal = 0;
  int skor = 0;
  String? jawabanDipilih;
  bool sudahDijawab = false;

  KuisViewModel(this.daftarSoal);

  Soal get soalSekarang => daftarSoal[indexSoal];

  bool get selesai => indexSoal >= daftarSoal.length;

  void jawab(String? jawaban) {
    if (sudahDijawab) return;

    sudahDijawab = true;
    jawabanDipilih = jawaban;

    if (jawaban == soalSekarang.jawabanBenar) {
      skor += 10;
    }

    notifyListeners();
  }

  void soalBerikutnya() {
    if (indexSoal < daftarSoal.length - 1) {
      indexSoal++;
      jawabanDipilih = null;
      sudahDijawab = false;
      notifyListeners();
    } else {
      indexSoal++;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}