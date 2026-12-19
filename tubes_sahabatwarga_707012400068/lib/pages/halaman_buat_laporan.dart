import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/laporan_model.dart';

class HalamanBuatLaporan extends StatefulWidget {
  const HalamanBuatLaporan({super.key});

  @override
  State<HalamanBuatLaporan> createState() => _HalamanBuatLaporanState();
}

class _HalamanBuatLaporanState extends State<HalamanBuatLaporan> {
  static const _kategoriLaporan = [
    'Pencurian',
    'Kekerasan',
    'Penipuan',
    'Perusakan',
    'Gangguan keamanan',
    'Lainnya',
  ];

  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _deskripsiController = TextEditingController();
  final _lokasiController = TextEditingController();
  String _kategoriTerpilih = _kategoriLaporan.first;
  bool _sedangMengirim = false;

  @override
  void dispose() {
    _judulController.dispose();
    _deskripsiController.dispose();
    _lokasiController.dispose();
    super.dispose();
  }

  Future<void> _kirimLaporan() async {
    if (_sedangMengirim || !_formKey.currentState!.validate()) return;

    setState(() {
      _sedangMengirim = true;
    });

    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;

    context.read<LaporanModel>().tambahLaporan(
      judul: _judulController.text,
      kategori: _kategoriTerpilih,
      deskripsi: _deskripsiController.text,
      lokasi: _lokasiController.text,
    );

    setState(() {
      _sedangMengirim = false;
      _judulController.clear();
      _deskripsiController.clear();
      _lokasiController.clear();
      _kategoriTerpilih = _kategoriLaporan.first;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Laporan berhasil dikirim dan tercatat.')),
    );
  }

  String? _wajibDiisi(String? nilai) {
    if (nilai == null || nilai.trim().isEmpty) {
      return 'Bagian ini wajib diisi.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buat Laporan')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Sampaikan informasi kejadian secara jelas. '
              'Hindari membagikan informasi yang belum terverifikasi.',
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              initialValue: _kategoriTerpilih,
              decoration: const InputDecoration(
                labelText: 'Jenis kejadian',
                prefixIcon: Icon(Icons.category_outlined),
                border: OutlineInputBorder(),
              ),
              items: _kategoriLaporan
                  .map(
                    (kategori) => DropdownMenuItem(
                      value: kategori,
                      child: Text(kategori),
                    ),
                  )
                  .toList(),
              onChanged: _sedangMengirim
                  ? null
                  : (kategori) {
                      if (kategori == null) return;
                      setState(() {
                        _kategoriTerpilih = kategori;
                      });
                    },
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const ValueKey('judul-laporan'),
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul laporan',
                hintText: 'Contoh: Kehilangan sepeda motor',
                prefixIcon: Icon(Icons.edit_outlined),
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: _wajibDiisi,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const ValueKey('lokasi-laporan'),
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi kejadian',
                hintText: 'Kelurahan, kecamatan, atau patokan',
                prefixIcon: Icon(Icons.location_on_outlined),
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
              validator: _wajibDiisi,
            ),
            const SizedBox(height: 16),
            TextFormField(
              key: const ValueKey('deskripsi-laporan'),
              controller: _deskripsiController,
              decoration: const InputDecoration(
                labelText: 'Kronologi singkat',
                hintText: 'Tuliskan waktu dan kejadian yang diketahui',
                alignLabelWithHint: true,
                prefixIcon: Icon(Icons.notes_outlined),
                border: OutlineInputBorder(),
              ),
              minLines: 4,
              maxLines: 6,
              textCapitalization: TextCapitalization.sentences,
              validator: _wajibDiisi,
            ),
            const SizedBox(height: 20),
            if (_sedangMengirim) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              const Text(
                'Sedang mengirim laporan...',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
            ],
            FilledButton.icon(
              onPressed: _sedangMengirim ? null : _kirimLaporan,
              icon: _sedangMengirim
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.send_outlined),
              label: Text(_sedangMengirim ? 'Mengirim...' : 'Kirim laporan'),
            ),
          ],
        ),
      ),
    );
  }
}
