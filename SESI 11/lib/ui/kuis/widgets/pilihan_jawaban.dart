import 'package:flutter/material.dart';
import '../../core/motion.dart';

class PilihanJawaban extends StatelessWidget {
  final String pilihan;
  final String jawabanBenar;
  final String? jawabanDipilih;
  final bool sudahDijawab;
  final VoidCallback onTap;

  const PilihanJawaban({
    super.key,
    required this.pilihan,
    required this.jawabanBenar,
    required this.jawabanDipilih,
    required this.sudahDijawab,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bool dipilih = pilihan == jawabanDipilih;
    final bool benar = pilihan == jawabanBenar;

    Color warna = Colors.white;
    Color warnaTeks = Colors.black87;
    Color border = Colors.grey.shade300;

    if (sudahDijawab && benar) {
      warna = Colors.green;
      warnaTeks = Colors.white;
      border = Colors.green;
    } else if (sudahDijawab && dipilih && !benar) {
      warna = Colors.red;
      warnaTeks = Colors.white;
      border = Colors.red;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: sudahDijawab ? null : onTap,
        child: AnimatedContainer(
          duration: Motion.duration(context, 300),
          curve: Motion.curve,
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: warna,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  pilihan,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: warnaTeks,
                  ),
                ),
              ),
              if (sudahDijawab && benar)
                const Icon(Icons.check_circle, color: Colors.white),
              if (sudahDijawab && dipilih && !benar)
                const Icon(Icons.cancel, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}