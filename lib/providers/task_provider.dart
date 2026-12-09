import 'package:flutter/foundation.dart';
import '../models/tugas_kuliah.dart';

class TaskProvider extends ChangeNotifier {
  final List<TugasKuliah> _daftarTugas = [];

  //logic: getter daftar tugas yang tidak bisa diubah langsung dari luar
  List<TugasKuliah> get daftarTugas => List.unmodifiable(_daftarTugas);

  //logic: getter ringkasan statistik tugas
  int get totalTugas => _daftarTugas.length;
  int get tugasSelesai => _daftarTugas.where((t) => t.selesai).length;
  int get tugasAktif => _daftarTugas.where((t) => !t.selesai).length;
  double get persentaseSelesai =>
      totalTugas == 0 ? 0 : (tugasSelesai / totalTugas) * 100;

  //logic: tambah tugas baru ke daftar
  void tambahTugas({
    required String judul,
    required String mataKuliah,
    required DateTime tenggat,
  }) {
    final tugasBaru = TugasKuliah(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      judul: judul,
      mataKuliah: mataKuliah,
      tenggat: tenggat,
    );
    _daftarTugas.add(tugasBaru);
    notifyListeners();
  }

  //logic: ubah status selesai tugas berdasarkan id
  void toggleSelesai(String id) {
    final index = _daftarTugas.indexWhere((t) => t.id == id);
    if (index == -1) return;

    final tugas = _daftarTugas[index];
    _daftarTugas[index] = tugas.copyWith(selesai: !tugas.selesai);
    notifyListeners();
  }

  //logic: hapus tugas berdasarkan id
  void hapusTugas(String id) {
    _daftarTugas.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
