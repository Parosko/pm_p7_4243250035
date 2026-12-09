import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'router/app_router.dart';

void main() {
  //logic: sediakan TaskProvider di atas pohon widget
  runApp(
    ChangeNotifierProvider(
      create: (_) => TaskProvider(),
      child: const PlannerTugasApp(),
    ),
  );
}

class PlannerTugasApp extends StatelessWidget {
  const PlannerTugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    //tampilan: root aplikasi dengan Material 3 dan go_router
    return MaterialApp.router(
      title: 'Planner Tugas Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.indigo,
        useMaterial3: true,
      ),
      routerConfig: appRouter,
    );
  }
}
