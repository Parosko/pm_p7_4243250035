import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../pages/daftar_tugas_page.dart';
import '../pages/form_tugas_page.dart';
import '../pages/statistik_page.dart';
import '../providers/task_provider.dart';

//logic: konfigurasi rute go_router dengan shell navigasi bawah
final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _KerangkaNavigasi(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => const DaftarTugasPage(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/statistik',
              builder: (context, state) => const StatistikPage(),
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/tambah',
      builder: (context, state) => const FormTugasPage(),
    ),
  ],
);

class _KerangkaNavigasi extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _KerangkaNavigasi({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    //tampilan: shell navigasi dengan badge jumlah tugas aktif memakai Selector
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        destinations: [
          NavigationDestination(
            icon: Selector<TaskProvider, int>(
              //logic: rebuild badge hanya saat jumlah tugas aktif berubah
              selector: (_, provider) => provider.tugasAktif,
              builder: (_, jumlahAktif, _) => Badge.count(
                count: jumlahAktif,
                isLabelVisible: jumlahAktif > 0,
                child: const Icon(Icons.list_alt),
              ),
            ),
            label: 'Tugas',
          ),
          const NavigationDestination(
            icon: Icon(Icons.bar_chart),
            label: 'Statistik',
          ),
        ],
      ),
    );
  }
}
