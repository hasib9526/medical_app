import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'data/database/app_database.dart';
import 'data/datasources/medicine_local_datasource.dart';
import 'domain/usecases/medicine/medicine_usecases.dart';
import 'services/notification/notification_service.dart';
import 'services/alarm/alarm_scheduler_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();
  await NotificationService().initialize();
  await AlarmSchedulerService(NotificationService()).initialize();

  // Seed Bangladeshi medicine database on first launch
  await seedMedicinesIfEmpty(sl<AppDatabase>(), sl<SeedMedicinesUseCase>());

  runApp(const ProviderScope(child: MedremindApp()));
}

class MedremindApp extends StatelessWidget {
  const MedremindApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Medremind',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark, // Always dark — Glassmorphism design
      routerConfig: appRouter,
    );
  }
}
