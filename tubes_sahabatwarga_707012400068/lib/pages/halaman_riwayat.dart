import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/laporan_model.dart';
import '../widgets/kartu_laporan.dart';

class HalamanRiwayat extends StatelessWidget {
  const HalamanRiwayat({super.key});

  @override
  Widget build(BuildContext context) {
    final laporanModel = context.watch<LaporanModel>();
    final daftarLaporan = laporanModel.daftarLaporan;

    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Laporan')),
      body: daftarLaporan.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.inbox_outlined, size: 64),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada laporan kriminalitas.',
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Laporan yang dikirim akan muncul di sini.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Text(
                  '${laporanModel.totalLaporan} laporan tercatat pada sesi ini',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 12),
                ...daftarLaporan.map(
                  (laporan) => KartuLaporan(laporan: laporan),
                ),
              ],
            ),
    );
  }
}
