import 'package:flutter/foundation.dart';

class LaporanWarga {
  const LaporanWarga({
    required this.nomor,
    required this.judul,
    required this.kategori,
    required this.deskripsi,
    required this.lokasi,
    required this.dibuatPada,
  });

  final String nomor;
  final String judul;
  final String kategori;
  final String deskripsi;
  final String lokasi;
  final DateTime dibuatPada;
}

class LaporanModel extends ChangeNotifier {
  final List<LaporanWarga> _daftarLaporan = [];

  List<LaporanWarga> get daftarLaporan => List.unmodifiable(_daftarLaporan);

  int get totalLaporan => _daftarLaporan.length;

  void tambahLaporan({
    required String judul,
    required String kategori,
    required String deskripsi,
    required String lokasi,
  }) {
    final dibuatPada = DateTime.now();
    _daftarLaporan.insert(
      0,
      LaporanWarga(
        nomor: 'SW-${dibuatPada.microsecondsSinceEpoch}',
        judul: judul.trim(),
        kategori: kategori,
        deskripsi: deskripsi.trim(),
        lokasi: lokasi.trim(),
        dibuatPada: dibuatPada,
      ),
    );
    notifyListeners();
  }
}
