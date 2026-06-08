import 'package:get_it/get_it.dart';

import '../../data/database/app_database.dart';
import '../../data/repositories/alarm_repository_impl.dart';
import '../../data/repositories/doctor_repository_impl.dart';
import '../../data/repositories/medicine_repository_impl.dart';
import '../../data/repositories/patient_repository_impl.dart';
import '../../data/repositories/visit_history_repository_impl.dart';
import '../../domain/repositories/alarm_repository.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../../domain/repositories/patient_repository.dart';
import '../../domain/repositories/visit_history_repository.dart';
import '../../domain/usecases/alarm/create_alarm_usecase.dart';
import '../../domain/usecases/alarm/get_alarms_usecase.dart';
import '../../domain/usecases/alarm/toggle_alarm_usecase.dart';
import '../../domain/usecases/doctor/doctor_usecases.dart';
import '../../domain/usecases/medicine/medicine_usecases.dart';
import '../../domain/usecases/patient/patient_usecases.dart';
import '../../domain/usecases/visit_history/visit_history_usecases.dart';
import '../../services/alarm/alarm_scheduler_service.dart';
import '../../services/notification/notification_service.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  // Core services
  sl.registerLazySingleton<NotificationService>(() => NotificationService());
  sl.registerLazySingleton<AlarmSchedulerService>(
      () => AlarmSchedulerService(sl()));

  // Database
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());

  // Repositories
  sl.registerLazySingleton<PatientRepository>(
      () => PatientRepositoryImpl(sl()));
  sl.registerLazySingleton<DoctorRepository>(() => DoctorRepositoryImpl(sl()));
  sl.registerLazySingleton<MedicineRepository>(
      () => MedicineRepositoryImpl(sl()));
  sl.registerLazySingleton<AlarmRepository>(() => AlarmRepositoryImpl(sl()));
  sl.registerLazySingleton<VisitHistoryRepository>(
      () => VisitHistoryRepositoryImpl(sl()));

  // Patient use cases
  sl.registerFactory(() => GetAllPatientsUseCase(sl()));
  sl.registerFactory(() => CreatePatientUseCase(sl()));
  sl.registerFactory(() => UpdatePatientUseCase(sl()));
  sl.registerFactory(() => DeletePatientUseCase(sl()));

  // Doctor use cases
  sl.registerFactory(() => GetDoctorsByPatientUseCase(sl()));
  sl.registerFactory(() => CreateDoctorUseCase(sl()));
  sl.registerFactory(() => UpdateDoctorUseCase(sl()));
  sl.registerFactory(() => DeleteDoctorUseCase(sl()));

  // Medicine use cases
  sl.registerFactory(() => GetAllMedicinesUseCase(sl()));
  sl.registerFactory(() => SearchMedicinesUseCase(sl()));
  sl.registerFactory(() => SeedMedicinesUseCase(sl()));

  // Alarm use cases
  sl.registerFactory(() => CreateAlarmUseCase(sl()));
  sl.registerFactory(() => GetAlarmsByPatientUseCase(sl()));
  sl.registerFactory(() => GetActiveAlarmsUseCase(sl()));
  sl.registerFactory(() => ToggleAlarmUseCase(sl()));
  sl.registerFactory(() => DeleteAlarmUseCase(sl()));

  // Visit History use cases
  sl.registerFactory(() => GetVisitsByPatientUseCase(sl()));
  sl.registerFactory(() => GetVisitsByDoctorUseCase(sl()));
  sl.registerFactory(() => CreateVisitUseCase(sl()));
  sl.registerFactory(() => UpdateVisitUseCase(sl()));
  sl.registerFactory(() => DeleteVisitUseCase(sl()));
}
