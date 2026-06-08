import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../providers/dashboard_providers.dart';
import '../widgets/compliance_ring.dart';
import '../widgets/calendar_strip.dart';
import '../widgets/timeline_slot.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activePatientAsync = ref.watch(activePatientProvider);
    final activePatient = activePatientAsync.asData?.value;
    final todayAlarms = ref.watch(todayAlarmsProvider);
    final compliance = ref.watch(complianceProvider);

    // No patient yet — show setup screen first
    if (activePatientAsync.hasValue && activePatient == null) {
      return _NoPatientSetup(onCreated: () {});
    }

    return Scaffold(
      backgroundColor: AppColors.obsidian,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // ── Glassy App Bar ───────────────────────────────
          SliverAppBar(
            expandedHeight: 0,
            floating: true,
            backgroundColor: Colors.transparent,
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.obsidian, Colors.transparent],
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined,
                    color: AppColors.textSecondary),
                onPressed: () {},
              ),
              IconButton(
                icon: const Icon(Icons.settings_outlined,
                    color: AppColors.textSecondary),
                onPressed: () => context.push('/profile'),
              ),
            ],
          ),

          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 100),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // ── Header ───────────────────────────────────
                _WelcomeHeader(
                  patientName: activePatient?.name ?? 'Hafizur Rahman',
                  compliance: compliance,
                ),
                const SizedBox(height: 24),

                // ── Calendar Strip ────────────────────────────
                const CalendarStrip(),
                const SizedBox(height: 24),

                // ── Today's Timeline ──────────────────────────
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text("Today's Schedule",
                        style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 17,
                            fontWeight: FontWeight.w700)),
                    TextButton(
                      onPressed: () => context.push('/medications'),
                      child: const Text('View All',
                          style: TextStyle(
                              color: AppColors.neonPurple, fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                todayAlarms.when(
                  loading: () => const Center(
                      child: CircularProgressIndicator(
                          color: AppColors.neonPurple)),
                  error: (e, _) =>
                      Center(child: Text('Error: $e')),
                  data: (slots) {
                    if (slots.isEmpty) {
                      return _EmptySchedule(
                        onAdd: () => context.push(
                          '/medications/add',
                          extra: {'patientId': activePatient?.id ?? 0},
                        ),
                      );
                    }
                    return Column(
                      children: slots
                          .map((slot) => TimelineSlot(slot: slot))
                          .toList(),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ── Quick Action Cards ────────────────────────
                _QuickActions(
                  onAddMed: () => context.push(
                    '/medications/add',
                    extra: {'patientId': activePatient?.id ?? 0},
                  ),
                  onDoctors: () => context.push('/patients'),
                  onMedicines: () => context.push('/medex'),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ── No Patient Setup Screen ───────────────────────────────────────────────────
class _NoPatientSetup extends StatelessWidget {
  final VoidCallback onCreated;
  const _NoPatientSetup({required this.onCreated});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF2D1B69), Color(0xFF1A0F3C)],
                  ),
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonPurple.withValues(alpha: 0.3),
                      blurRadius: 32,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(Icons.person_add_rounded,
                    color: AppColors.neonPurple, size: 48),
              ),
              const SizedBox(height: 32),
              const Text(
                'Welcome to Medremind',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                'Medication add করতে আগে একটি\nPatient Profile তৈরি করুন।',
                style: TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 15,
                  height: 1.6,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.neonPurple,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => context.push('/patients/new'),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text(
                    'Create Profile',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Welcome Header ────────────────────────────────────────────────────────────
class _WelcomeHeader extends StatelessWidget {
  final String patientName;
  final double compliance;

  const _WelcomeHeader(
      {required this.patientName, required this.compliance});

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good Morning';
    if (h < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF2D1B69), // deep purple from image
            Color(0xFF1A0F3C),
            Color(0xFF0F0A20),
          ],
          stops: [0.0, 0.6, 1.0],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.neonPurple.withValues(alpha: 0.3),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonPurple.withValues(alpha: 0.25),
            blurRadius: 32,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_greeting,
                          style: TextStyle(
                              color: AppColors.neonPurpleLight
                                  .withValues(alpha: 0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 0.8)),
                      const SizedBox(height: 6),
                      Text(
                        patientName,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const GlassBadge(
                        label: 'On Track Today',
                        color: AppColors.taken,
                        icon: Icons.check_circle_outline_rounded,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                ComplianceRing(percentage: compliance, radius: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Empty State ───────────────────────────────────────────────────────────────
class _EmptySchedule extends StatelessWidget {
  final VoidCallback onAdd;
  const _EmptySchedule({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 20),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.neonPurpleDim,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.medication_rounded,
                color: AppColors.neonPurple, size: 32),
          ),
          const SizedBox(height: 16),
          const Text('No medications today',
              style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          const Text('Add your first medication to get started',
              style: TextStyle(color: AppColors.textMuted, fontSize: 13),
              textAlign: TextAlign.center),
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.neonPurple,
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Add Medication',
                style: TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

// ── Quick Actions ─────────────────────────────────────────────────────────────
class _QuickActions extends StatelessWidget {
  final VoidCallback onAddMed;
  final VoidCallback onDoctors;
  final VoidCallback onMedicines;

  const _QuickActions(
      {required this.onAddMed,
      required this.onDoctors,
      required this.onMedicines});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions',
            style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Row(
          children: [
            _ActionTile(
              icon: Icons.add_circle_rounded,
              label: 'Add Med',
              color: AppColors.neonPurple,
              onTap: onAddMed,
            ),
            const SizedBox(width: 12),
            _ActionTile(
              icon: Icons.local_hospital_rounded,
              label: 'Doctors',
              color: AppColors.teal,
              onTap: onDoctors,
            ),
            const SizedBox(width: 12),
            _ActionTile(
              icon: Icons.search_rounded,
              label: 'Medicine',
              color: AppColors.upcoming,
              onTap: onMedicines,
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ActionTile(
      {required this.icon,
      required this.label,
      required this.color,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.18),
                color.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 22),
              ),
              const SizedBox(height: 10),
              Text(label,
                  style: TextStyle(
                      color: color.withValues(alpha: 0.9),
                      fontSize: 11,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}
