import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/aktivitas_model.dart';

class AktivitasProvider extends ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  AktivitasFisik? _aktivitasHariIni;
  List<AktivitasFisik> _riwayatAktivitas = [];

  AktivitasFisik? get aktivitasHariIni => _aktivitasHariIni;
  List<AktivitasFisik> get riwayatAktivitas => _riwayatAktivitas;

  Future<void> loadAktivitasHariIni(int userId) async {
    final data = await _dbHelper.getAktivitasHariIni(userId);
    if (data != null) {
      _aktivitasHariIni = AktivitasFisik.fromMap(data);
    } else {
      _aktivitasHariIni = AktivitasFisik(
        userId: userId,
        tanggal: DateTime.now(),
        langkah: 0,
        jarakTempuh: 0.0,
        kalori: 0.0,
        durasiAktivitas: 0,
        akselerasi: 0.0,
      );
      final map = _aktivitasHariIni!.toMap();
      await _dbHelper.insertAktivitas(map);
    }
    notifyListeners();
  }

  Future<void> updateAktivitas(
    int userId,
    int langkah,
    double jarak,
    double kalori,
    int durasi,
    double akselerasi,
  ) async {
    await loadAktivitasHariIni(userId);

    if (_aktivitasHariIni != null) {
      var updated = _aktivitasHariIni!.copyWith(
        langkah: langkah,
        jarakTempuh: jarak,
        kalori: kalori,
        durasiAktivitas: durasi,
        akselerasi: akselerasi,
        updatedAt: DateTime.now(),
      );

      if (_aktivitasHariIni!.id != null) {
        await _dbHelper.updateAktivitas(_aktivitasHariIni!.id!, updated.toMap());
      } else {
        final map = updated.toMap();
        final id = await _dbHelper.insertAktivitas(map);
        updated = updated.copyWith(id: id);
      }

      _aktivitasHariIni = updated;
      notifyListeners();
    }
  }

  Future<void> loadRiwayat(int userId, DateTime start, DateTime end) async {
    final data = await _dbHelper.getAktivitasByDateRange(userId, start, end);
    _riwayatAktivitas = data.map((e) => AktivitasFisik.fromMap(e)).toList();
    notifyListeners();
  }
}
