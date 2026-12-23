import 'dart:async';
import 'package:flutter/material.dart';

import '../../domain/models/soal.dart';
import '../core/motion.dart';
import '../hasil/hasil_screen.dart';
import 'kuis_view_model.dart';
import 'widgets/bar_waktu.dart';
import 'widgets/pilihan_jawaban.dart';

class KuisScreen extends StatefulWidget {
  final String kategori;
  final IconData ikon;
  final Color warna;
  final List<Soal> daftarSoal;

  const KuisScreen({
    super.key,
    required this.kategori,
    required this.ikon,
    required this.warna,
    required this.daftarSoal,
  });

  @override
  State<KuisScreen> createState() => _KuisScreenState();
}

class _KuisScreenState extends State<KuisScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final KuisViewModel _viewModel;

  Timer? _feedbackTimer;

  @override
  void initState() {
    super.initState();

    _viewModel = KuisViewModel(widget.daftarSoal);
    _viewModel.addListener(_updateUI);

    _controller = AnimationController(
      vsync: this,
      duration: Motion.quizDuration,
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _jawab(null);
      }
    });

    _mulaiTimer();
  }

  void _updateUI() {
    if (mounted) setState(() {});
  }

  void _mulaiTimer() {
    _controller.forward(from: 0);
  }

  void _jawab(String? jawaban) {
    if (_viewModel.sudahDijawab) return;

    _controller.stop();
    _viewModel.jawab(jawaban);

    _feedbackTimer?.cancel();
    _feedbackTimer = Timer(const Duration(milliseconds: 1000), () {
      if (!mounted) return;

      if (_viewModel.indexSoal == widget.daftarSoal.length - 1) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => HasilScreen(
              skor: _viewModel.skor,
              totalSoal: widget.daftarSoal.length,
            ),
          ),
        );
      } else {
        _viewModel.soalBerikutnya();
        _mulaiTimer();
      }
    });
  }

  @override
  void dispose() {
    _feedbackTimer?.cancel();
    _controller.dispose();
    _viewModel.removeListener(_updateUI);
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final soal = _viewModel.soalSekarang;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: Text(widget.kategori),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Hero(
                    tag: 'kategori_${widget.kategori}',
                    child: CircleAvatar(
                      radius: 27,
                      backgroundColor: widget.warna.withOpacity(0.15),
                      child: Icon(
                        widget.ikon,
                        color: widget.warna,
                        size: 30,
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(
                      widget.kategori,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      const Text('SKOR'),
                      AnimatedSwitcher(
                        duration: Motion.duration(context, 400),
                        transitionBuilder: (child, animation) {
                          return ScaleTransition(
                            scale: animation,
                            child: child,
                          );
                        },
                        child: Text(
                          '${_viewModel.skor}',
                          key: ValueKey(_viewModel.skor),
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),

              BarWaktu(animation: _controller),

              const SizedBox(height: 30),

              Text(
                'Pertanyaan ${_viewModel.indexSoal + 1} dari ${widget.daftarSoal.length}',
                style: const TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                soal.pertanyaan,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              Expanded(
                child: ListView.builder(
                  itemCount: soal.pilihan.length,
                  itemBuilder: (context, index) {
                    final pilihan = soal.pilihan[index];

                    return PilihanJawaban(
                      pilihan: pilihan,
                      jawabanBenar: soal.jawabanBenar,
                      jawabanDipilih: _viewModel.jawabanDipilih,
                      sudahDijawab: _viewModel.sudahDijawab,
                      onTap: () => _jawab(pilihan),
                    );
                  },
                ),
              ),

              if (_viewModel.sudahDijawab)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: _viewModel.jawabanDipilih == soal.jawabanBenar
                        ? Colors.green.shade100
                        : Colors.red.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _viewModel.jawabanDipilih == null
                        ? 'Waktu habis! Jawaban benar: ${soal.jawabanBenar}'
                        : _viewModel.jawabanDipilih == soal.jawabanBenar
                        ? 'Benar! Jawaban kamu tepat.'
                        : 'Kurang tepat! Jawaban benar: ${soal.jawabanBenar}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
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