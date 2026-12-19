import 'package:flutter/material.dart';

import '../models/laporan_model.dart';

class KartuLaporan extends StatelessWidget {
  const KartuLaporan({required this.laporan, super.key});

  final LaporanWarga laporan;

  @override
  Widget build(BuildContext context) {
    final tanggal = laporan.dibuatPada;
    final waktu =
        '${tanggal.day.toString().padLeft(2, '0')}/'
        '${tanggal.month.toString().padLeft(2, '0')}/'
        '${tanggal.year} '
        '${tanggal.hour.toString().padLeft(2, '0')}:'
        '${tanggal.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Theme.of(context).colorScheme.errorContainer,
          child: Icon(
            Icons.local_police_outlined,
            color: Theme.of(context).colorScheme.onErrorContainer,
          ),
        ),
        title: Text(
          laporan.judul,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(
            '${laporan.kategori} • ${laporan.lokasi}\n'
            '$waktu • Menunggu ditinjau',
          ),
        ),
        isThreeLine: true,
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
