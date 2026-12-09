import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../models/tugas_kuliah.dart';
import '../providers/task_provider.dart';
import '../widgets/kartu_tugas.dart';

enum FilterTugas { semua, aktif, selesai }

class DaftarTugasPage extends StatefulWidget {
  const DaftarTugasPage({super.key});

  @override
  State<DaftarTugasPage> createState() => _DaftarTugasPageState();
}

class _DaftarTugasPageState extends State<DaftarTugasPage> {
  //logic: ephemeral state lokal untuk filter aktif
  FilterTugas _filterAktif = FilterTugas.semua;

  //logic: saring daftar tugas sesuai chip yang dipilih
  List<TugasKuliah> _terapkanFilter(List<TugasKuliah> semuaTugas) {
    switch (_filterAktif) {
      case FilterTugas.semua:
        return semuaTugas;
      case FilterTugas.aktif:
        return semuaTugas.where((t) => !t.selesai).toList();
      case FilterTugas.selesai:
        return semuaTugas.where((t) => t.selesai).toList();
    }
  }

  String _labelFilter(FilterTugas filter) {
    switch (filter) {
      case FilterTugas.semua:
        return 'Semua';
      case FilterTugas.aktif:
        return 'Aktif';
      case FilterTugas.selesai:
        return 'Selesai';
    }
  }

  @override
  Widget build(BuildContext context) {
    //logic: baca dan dengarkan perubahan daftar tugas dari provider
    final semuaTugas = context.watch<TaskProvider>().daftarTugas;
    final tugasTampil = _terapkanFilter(semuaTugas);

    //tampilan: halaman daftar tugas dengan filter chip dan list kartu
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Tugas Kuliah'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                for (final filter in FilterTugas.values) ...[
                  FilterChip(
                    label: Text(_labelFilter(filter)),
                    selected: _filterAktif == filter,
                    onSelected: (_) {
                      //logic: ubah filter lokal dengan setState
                      setState(() => _filterAktif = filter);
                    },
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          Expanded(
            child: tugasTampil.isEmpty
                ? Center(
                    child: Text(
                      semuaTugas.isEmpty
                          ? 'Belum ada tugas. Tekan + untuk menambah.'
                          : 'Tidak ada tugas untuk filter ini.',
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: 88),
                    itemCount: tugasTampil.length,
                    itemBuilder: (context, index) {
                      final tugas = tugasTampil[index];
                      return KartuTugas(
                        tugas: tugas,
                        //logic: pakai read di callback agar tidak ikut rebuild
                        onToggle: () =>
                            context.read<TaskProvider>().toggleSelesai(tugas.id),
                        onHapus: () =>
                            context.read<TaskProvider>().hapusTugas(tugas.id),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/tambah'),
        icon: const Icon(Icons.add),
        label: const Text('Tambah Tugas'),
      ),
    );
  }
}
