import 'package:flutter_test/flutter_test.dart';
import 'package:planner_tugas_kuliah/providers/task_provider.dart';

void main() {
  group('TaskProvider Unit Test', () {
    test('tambahTugas menambah tugas dan memicu notifikasi', () {
      final provider = TaskProvider();
      var notifikasi = 0;
      provider.addListener(() => notifikasi++);

      provider.tambahTugas(
        judul: 'Tugas Rutin 7',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 16),
      );

      expect(provider.totalTugas, 1);
      expect(provider.tugasAktif, 1);
      expect(provider.tugasSelesai, 0);
      expect(provider.daftarTugas.first.judul, 'Tugas Rutin 7');
      expect(notifikasi, 1);
    });

    test('toggleSelesai mengubah status selesai dan statistik', () {
      final provider = TaskProvider();
      provider.tambahTugas(
        judul: 'Laporan Praktikum',
        mataKuliah: 'Basis Data',
        tenggat: DateTime(2026, 12, 18),
      );

      var notifikasi = 0;
      provider.addListener(() => notifikasi++);

      final id = provider.daftarTugas.first.id;
      provider.toggleSelesai(id);

      expect(provider.daftarTugas.first.selesai, isTrue);
      expect(provider.tugasSelesai, 1);
      expect(provider.tugasAktif, 0);
      expect(provider.persentaseSelesai, 100.0);
      expect(notifikasi, 1);
    });

    test('hapusTugas menghapus tugas dari daftar dan memperbarui total', () {
      final provider = TaskProvider();
      provider.tambahTugas(
        judul: 'Quiz State Management',
        mataKuliah: 'Pemrograman Mobile',
        tenggat: DateTime(2026, 12, 20),
      );

      var notifikasi = 0;
      provider.addListener(() => notifikasi++);

      final id = provider.daftarTugas.first.id;
      provider.hapusTugas(id);

      expect(provider.totalTugas, 0);
      expect(provider.daftarTugas, isEmpty);
      expect(notifikasi, 1);
    });
  });
}
