import 'package:flutter/material.dart';
import '../core/motion.dart';
import '../kategori/kategori_screen.dart';

class HasilScreen extends StatelessWidget {
  final int skor;
  final int totalSoal;

  const HasilScreen({
    super.key,
    required this.skor,
    required this.totalSoal,
  });

  @override
  Widget build(BuildContext context) {
    final durasi = Motion.duration(context, 1500);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.emoji_events,
                size: 100,
                color: Colors.orange,
              ),

              const SizedBox(height: 20),

              const Text(
                'Kuis Selesai!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Berikut hasil kuis yang berhasil kamu kerjakan.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 35),

              TweenAnimationBuilder<int>(
                tween: IntTween(begin: 0, end: skor),
                duration: durasi,
                curve: Motion.curve,
                builder: (context, nilai, child) {
                  return Text(
                    '$nilai',
                    key: const ValueKey('animated-score'),
                    style: const TextStyle(
                      fontSize: 65,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  );
                },
              ),

              const Text(
                'SKOR AKHIR',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Total soal: $totalSoal\nSkor maksimal: ${totalSoal * 10}',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const KategoriScreen(),
                      ),
                          (route) => false,
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'Ulangi Kuis',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}