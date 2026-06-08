import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/shell/main_shell.dart';
import '../../presentation/dashboard/screens/dashboard_screen.dart';
import '../../presentation/medications/screens/medications_screen.dart';
import '../../presentation/medications/screens/add_medication_screen.dart';
import '../../presentation/medications/screens/radial_time_picker_screen.dart';
import '../../presentation/profile/screens/profile_screen.dart';
import '../../presentation/patient/screens/patient_list_screen.dart';
import '../../presentation/patient/screens/patient_form_screen.dart';
import '../../presentation/doctor/screens/doctor_list_screen.dart';
import '../../presentation/doctor/screens/doctor_form_screen.dart';
import '../../presentation/doctor/screens/doctor_detail_screen.dart';
import '../../presentation/alarm/screens/alarm_list_screen.dart';
import '../../presentation/alarm/screens/alarm_form_screen.dart';
import '../../presentation/visit_history/screens/visit_history_list_screen.dart';
import '../../presentation/visit_history/screens/visit_history_form_screen.dart';
import '../../presentation/medex/screens/medex_search_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // ── Shell with bottom nav ─────────────────────────────────────────────
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => MainShell(navigationShell: shell),
      branches: [
        // Branch 0 — Home dashboard
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const DashboardScreen(),
            ),
          ],
        ),
        // Branch 1 — Medications
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/medications',
              builder: (_, _) => const MedicationsScreen(),
            ),
          ],
        ),
        // Branch 2 — Medex live search
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/medex',
              builder: (_, _) => const MedexSearchScreen(),
            ),
          ],
        ),
        // Branch 3 — Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (_, _) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),

    // ── Fullscreen routes (no bottom nav) ─────────────────────────────────

    // Add medication — without patient (uses first patient or 0)
    GoRoute(
      path: '/medications/add',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final pid = extra?['patientId'] as int? ?? 0;
        return AddMedicationScreen(patientId: pid);
      },
    ),
    // Add medication — with explicit patient id
    GoRoute(
      path: '/medications/add/:pid',
      builder: (context, state) => AddMedicationScreen(
        patientId: int.parse(state.pathParameters['pid']!),
      ),
    ),
    // Radial time picker
    GoRoute(
      path: '/time-picker',
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>?;
        final initial = extra?['initial'] as TimeOfDay? ??
            const TimeOfDay(hour: 8, minute: 0);
        final onConfirm =
            extra?['onConfirm'] as ValueChanged<TimeOfDay>?;
        return RadialTimePickerScreen(
          initial: initial,
          onConfirm: onConfirm ?? (_) {},
        );
      },
    ),

    // Patients
    GoRoute(
      path: '/patients',
      builder: (_, _) => const PatientListScreen(),
      routes: [
        GoRoute(
          path: 'new',
          builder: (_, _) => const PatientFormScreen(),
        ),
        GoRoute(
          path: ':pid/edit',
          builder: (context, state) => PatientFormScreen(
            patientId: int.parse(state.pathParameters['pid']!),
          ),
        ),
        GoRoute(
          path: ':pid/alarms',
          builder: (context, state) => AlarmListScreen(
            patientId: int.parse(state.pathParameters['pid']!),
          ),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => AlarmFormScreen(
                patientId: int.parse(state.pathParameters['pid']!),
              ),
            ),
          ],
        ),
        GoRoute(
          path: ':pid/doctors',
          builder: (context, state) => DoctorListScreen(
            patientId: int.parse(state.pathParameters['pid']!),
          ),
          routes: [
            GoRoute(
              path: 'new',
              builder: (context, state) => DoctorFormScreen(
                patientId: int.parse(state.pathParameters['pid']!),
              ),
            ),
            GoRoute(
              path: ':did',
              builder: (context, state) => DoctorDetailScreen(
                patientId: int.parse(state.pathParameters['pid']!),
                doctorId: int.parse(state.pathParameters['did']!),
              ),
              routes: [
                GoRoute(
                  path: 'edit',
                  builder: (context, state) => DoctorFormScreen(
                    patientId:
                        int.parse(state.pathParameters['pid']!),
                    doctorId:
                        int.parse(state.pathParameters['did']!),
                  ),
                ),
                GoRoute(
                  path: 'visits',
                  builder: (context, state) => VisitHistoryListScreen(
                    patientId:
                        int.parse(state.pathParameters['pid']!),
                    doctorId:
                        int.parse(state.pathParameters['did']!),
                    doctorName:
                        state.uri.queryParameters['name'] ?? 'Doctor',
                  ),
                ),
                GoRoute(
                  path: 'visits/new',
                  builder: (context, state) => VisitHistoryFormScreen(
                    patientId:
                        int.parse(state.pathParameters['pid']!),
                    doctorId:
                        int.parse(state.pathParameters['did']!),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],

  errorBuilder: (context, state) => Scaffold(
    backgroundColor: const Color(0xFF0B0F19),
    body: Center(
      child: Text(
        'Page not found\n${state.error}',
        style: const TextStyle(color: Color(0xFF6B7594)),
        textAlign: TextAlign.center,
      ),
    ),
  ),
);
