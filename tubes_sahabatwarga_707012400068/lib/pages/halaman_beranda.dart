import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/laporan_model.dart';
import '../widgets/kartu_laporan.dart';

class HalamanBeranda extends StatelessWidget {
  const HalamanBeranda({required this.onBuatLaporan, super.key});

  final VoidCallback onBuatLaporan;

  @override
  Widget build(BuildContext context) {
    final laporanModel = context.watch<LaporanModel>();
    final laporanTerbaru = laporanModel.daftarLaporan.take(3).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('SahabatWarga'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.shield_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Palembang aman dimulai dari kepedulian kita.',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Laporkan kejadian kriminalitas dengan informasi yang '
                  'jelas agar dapat ditindaklanjuti.',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onBuatLaporan,
                  icon: const Icon(Icons.add_alert_outlined),
                  label: const Text('Buat laporan'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const CircleAvatar(
                child: Icon(Icons.assignment_outlined),
              ),
              title: const Text('Laporan warga'),
              subtitle: const Text('Jumlah laporan pada sesi ini'),
              trailing: Text(
                '${laporanModel.totalLaporan}',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Laporan terbaru',
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          if (laporanTerbaru.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'Belum ada laporan. Gunakan tombol Laporkan untuk '
                  'mengirim informasi kejadian.',
                ),
              ),
            )
          else
            ...laporanTerbaru.map((laporan) => KartuLaporan(laporan: laporan)),
        ],
      ),
    );
  }
}
