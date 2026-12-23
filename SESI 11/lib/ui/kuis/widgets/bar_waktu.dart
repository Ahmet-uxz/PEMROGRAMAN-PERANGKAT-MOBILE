import 'package:flutter/material.dart';

class BarWaktu extends StatelessWidget {
  final Animation<double> animation;

  const BarWaktu({
    super.key,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final sisaWaktu = (15 * (1 - animation.value)).ceil();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Waktu tersisa',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  '$sisaWaktu detik',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: LinearProgressIndicator(
                value: 1 - animation.value,
                minHeight: 10,
                backgroundColor: Colors.grey.shade300,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Colors.blue,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}