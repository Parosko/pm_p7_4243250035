import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class StatistikPage extends StatelessWidget {
  const StatistikPage({super.key});

  @override
  Widget build(BuildContext context) {
    //logic: dengarkan perubahan statistik dari TaskProvider
    final provider = context.watch<TaskProvider>();
    final total = provider.totalTugas;
    final selesai = provider.tugasSelesai;
    final aktif = provider.tugasAktif;
    final persentase = provider.persentaseSelesai;

    //tampilan: halaman ringkasan statistik dan progres tugas
    return Scaffold(
      appBar: AppBar(
        title: const Text('Statistik Tugas'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progres Penyelesaian',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: total == 0 ? 0 : persentase / 100,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${persentase.toStringAsFixed(1)}% selesai',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _KartuAngka(
                  label: 'Total Tugas',
                  nilai: '$total',
                  ikon: Icons.assignment,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuAngka(
                  label: 'Selesai',
                  nilai: '$selesai',
                  ikon: Icons.check_circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _KartuAngka(
                  label: 'Aktif',
                  nilai: '$aktif',
                  ikon: Icons.pending_actions,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _KartuAngka extends StatelessWidget {
  final String label;
  final String nilai;
  final IconData ikon;

  const _KartuAngka({
    required this.label,
    required this.nilai,
    required this.ikon,
  });

  @override
  Widget build(BuildContext context) {
    //tampilan: kartu ringkasan satu metrik statistik
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        child: Column(
          children: [
            Icon(ikon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              nilai,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
