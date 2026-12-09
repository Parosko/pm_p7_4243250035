import 'package:flutter/material.dart';
import '../models/tugas_kuliah.dart';

class KartuTugas extends StatelessWidget {
  final TugasKuliah tugas;
  final VoidCallback onToggle;
  final VoidCallback onHapus;

  const KartuTugas({
    super.key,
    required this.tugas,
    required this.onToggle,
    required this.onHapus,
  });

  //logic: format tanggal tenggat ke bentuk dd/MM/yyyy
  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    //tampilan: kartu item tugas dengan checkbox, info matkul, dan tombol hapus
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        leading: Checkbox(
          value: tugas.selesai,
          onChanged: (_) => onToggle(),
        ),
        title: Text(
          tugas.judul,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: tugas.selesai ? TextDecoration.lineThrough : null,
            color: tugas.selesai ? colorScheme.outline : null,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${tugas.mataKuliah} • Tenggat: ${_formatTanggal(tugas.tenggat)}',
          ),
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline, color: colorScheme.error),
          tooltip: 'Hapus tugas',
          onPressed: onHapus,
        ),
      ),
    );
  }
}
