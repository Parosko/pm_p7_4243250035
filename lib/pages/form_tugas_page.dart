import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class FormTugasPage extends StatefulWidget {
  const FormTugasPage({super.key});

  @override
  State<FormTugasPage> createState() => _FormTugasPageState();
}

class _FormTugasPageState extends State<FormTugasPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _judulController;
  late final TextEditingController _matkulController;
  DateTime _tenggat = DateTime.now().add(const Duration(days: 1));

  @override
  void initState() {
    super.initState();
    //logic: inisialisasi controller di initState
    _judulController = TextEditingController();
    _matkulController = TextEditingController();
  }

  @override
  void dispose() {
    //logic: bersihkan controller di dispose agar tidak memory leak
    _judulController.dispose();
    _matkulController.dispose();
    super.dispose();
  }

  //logic: pilih tanggal tenggat dengan pengecekan mounted
  Future<void> _pilihTanggal() async {
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tenggat,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
    );
    if (!mounted || hasil == null) return;
    setState(() => _tenggat = hasil);
  }

  //logic: validasi dan simpan tugas ke TaskProvider lalu kembali
  void _simpanTugas() {
    if (!_formKey.currentState!.validate()) return;

    context.read<TaskProvider>().tambahTugas(
          judul: _judulController.text.trim(),
          mataKuliah: _matkulController.text.trim(),
          tenggat: _tenggat,
        );
    context.pop();
  }

  String _formatTanggal(DateTime tanggal) {
    final hari = tanggal.day.toString().padLeft(2, '0');
    final bulan = tanggal.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${tanggal.year}';
  }

  @override
  Widget build(BuildContext context) {
    //tampilan: halaman form tambah tugas kuliah
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                border: OutlineInputBorder(),
              ),
              validator: (nilai) => (nilai == null || nilai.trim().isEmpty)
                  ? 'Judul tugas wajib diisi'
                  : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _matkulController,
              decoration: const InputDecoration(
                labelText: 'Mata Kuliah',
                border: OutlineInputBorder(),
              ),
              validator: (nilai) => (nilai == null || nilai.trim().isEmpty)
                  ? 'Mata kuliah wajib diisi'
                  : null,
            ),
            const SizedBox(height: 16),
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: Theme.of(context).colorScheme.outline),
              ),
              leading: const Icon(Icons.calendar_today),
              title: const Text('Tenggat Waktu'),
              subtitle: Text(_formatTanggal(_tenggat)),
              trailing: const Text('Ubah'),
              onTap: _pilihTanggal,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: _simpanTugas,
              icon: const Icon(Icons.save),
              label: const Text('Simpan Tugas'),
            ),
          ],
        ),
      ),
    );
  }
}
