import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../domain/entities/patient_entity.dart';
import '../../dashboard/providers/dashboard_providers.dart';
import '../../dashboard/widgets/compliance_ring.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final patientAsync = ref.watch(activePatientProvider);
    final compliance = ref.watch(complianceProvider);

    return Scaffold(
      backgroundColor: AppColors.obsidian,
      body: patientAsync.when(
        loading: () => const Center(
            child: CircularProgressIndicator(color: AppColors.neonPurple)),
        error: (e, _) => Center(child: Text('$e')),
        data: (patient) => patient == null
            ? _NoPatient(onAdd: () => context.push('/patients/new'))
            : _ProfileBody(patient: patient, compliance: compliance),
      ),
    );
  }
}

// ── No patient placeholder ─────────────────────────────────────────────────
class _NoPatient extends StatelessWidget {
  final VoidCallback onAdd;
  const _NoPatient({required this.onAdd});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.person_add_rounded,
                size: 64, color: AppColors.textMuted),
            const SizedBox(height: 16),
            const Text('No profile yet',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            const Text('Add your first patient profile',
                style: TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: 24),
            FilledButton.icon(
              style: FilledButton.styleFrom(
                  backgroundColor: AppColors.neonPurple),
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Profile'),
            ),
          ],
        ),
      );
}

// ── Full profile body ──────────────────────────────────────────────────────
class _ProfileBody extends StatelessWidget {
  final PatientEntity patient;
  final double compliance;

  const _ProfileBody({required this.patient, required this.compliance});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // ── Header ─────────────────────────────────────
        SliverAppBar(
          expandedHeight: 220,
          pinned: true,
          backgroundColor: AppColors.obsidian,
          flexibleSpace: FlexibleSpaceBar(
            background: _ProfileHeader(
                patient: patient, compliance: compliance),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit_rounded,
                  color: AppColors.textSecondary),
              onPressed: () =>
                  context.push('/patients/${patient.id}/edit'),
            ),
          ],
        ),

        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              // ── Compliance graph ──────────────────────
              const _ComplianceGraph(),
              const SizedBox(height: 16),

              // ── Streak ────────────────────────────────
              _StreakCard(days: 15),
              const SizedBox(height: 16),

              // ── Info sections ─────────────────────────
              _InfoSection(
                title: 'Personal Info',
                icon: Icons.person_outline_rounded,
                children: [
                  _InfoRow('Age', '${patient.age} years'),
                  if (patient.bloodGroup != null)
                    _InfoRow('Blood Group', patient.bloodGroup!),
                  _InfoRow('Profile', patient.profileLabel),
                ],
              ),
              const SizedBox(height: 12),

              if (patient.allergies.isNotEmpty)
                _InfoSection(
                  title: 'Allergies',
                  icon: Icons.warning_amber_rounded,
                  iconColor: AppColors.missed,
                  children: patient.allergies
                      .map((a) => _InfoRow('•', a))
                      .toList(),
                ),
              if (patient.allergies.isNotEmpty) const SizedBox(height: 12),

              if (patient.ongoingPrescriptions.isNotEmpty)
                _InfoSection(
                  title: 'Ongoing Prescriptions',
                  icon: Icons.description_outlined,
                  children: patient.ongoingPrescriptions
                      .map((p) => _InfoRow('•', p))
                      .toList(),
                ),
              if (patient.ongoingPrescriptions.isNotEmpty)
                const SizedBox(height: 12),

              // ── Settings ──────────────────────────────
              _InfoSection(
                title: 'App Settings',
                icon: Icons.settings_outlined,
                children: [
                  _ToggleRow('Dark Theme', true, (_) {}),
                  _ToggleRow('Sound Alerts', true, (_) {}),
                  _ToggleRow('Caregiver Alerts', false, (_) {}),
                ],
              ),
            ]),
          ),
        ),
      ],
    );
  }
}

// ── Profile Header ─────────────────────────────────────────────────────────
class _ProfileHeader extends StatelessWidget {
  final PatientEntity patient;
  final double compliance;

  const _ProfileHeader(
      {required this.patient, required this.compliance});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1A0B3B), AppColors.obsidian],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.neonPurple, Color(0xFF5B2FD4)],
                  ),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonPurple.withValues(alpha: 0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    patient.name.isNotEmpty
                        ? patient.name[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Name + meta
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(patient.name,
                        style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.w800)),
                    const SizedBox(height: 4),
                    Text(
                      '${patient.profileLabel} · ${patient.age}y',
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 13),
                    ),
                    const SizedBox(height: 8),
                    if (patient.bloodGroup != null)
                      GlassBadge(
                        label: patient.bloodGroup!,
                        color: AppColors.missed,
                        icon: Icons.water_drop_rounded,
                      ),
                  ],
                ),
              ),

              // Compliance ring
              ComplianceRing(percentage: compliance, radius: 36),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Compliance line graph ──────────────────────────────────────────────────
class _ComplianceGraph extends StatelessWidget {
  const _ComplianceGraph();

  @override
  Widget build(BuildContext context) {
    // Mock weekly compliance data
    final data = [0.6, 0.8, 0.7, 1.0, 0.9, 0.75, 0.85];

    return GlassContainer(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.analytics_rounded,
                  color: AppColors.neonPurple, size: 16),
              SizedBox(width: 8),
              Text('Monthly Compliance',
                  style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 14,
                      fontWeight: FontWeight.w700)),
              Spacer(),
              Text('Last 7 days',
                  style:
                      TextStyle(color: AppColors.textMuted, fontSize: 11)),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 80,
            child: CustomPaint(
              size: Size.infinite,
              painter: _LineGraphPainter(data: data),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                .map((d) => Text(d,
                    style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 10)))
                .toList(),
          ),
        ],
      ),
    );
  }
}

class _LineGraphPainter extends CustomPainter {
  final List<double> data;
  _LineGraphPainter({required this.data});

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final points = <Offset>[];
    for (int i = 0; i < data.length; i++) {
      final x = i * size.width / (data.length - 1);
      final y = size.height * (1 - data[i]);
      points.add(Offset(x, y));
    }

    // Gradient fill
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1 = Offset(
          (points[i - 1].dx + points[i].dx) / 2, points[i - 1].dy);
      final cp2 =
          Offset((points[i - 1].dx + points[i].dx) / 2, points[i].dy);
      path.cubicTo(
          cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i].dx, points[i].dy);
    }
    path
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.neonPurple.withValues(alpha: 0.4),
            Colors.transparent
          ],
        ).createShader(Rect.fromLTWH(0, 0, size.width, size.height)),
    );

    // Line
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      final cp1 = Offset(
          (points[i - 1].dx + points[i].dx) / 2, points[i - 1].dy);
      final cp2 =
          Offset((points[i - 1].dx + points[i].dx) / 2, points[i].dy);
      linePath.cubicTo(
          cp1.dx, cp1.dy, cp2.dx, cp2.dy, points[i].dx, points[i].dy);
    }
    canvas.drawPath(
      linePath,
      Paint()
        ..color = AppColors.neonPurple
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    // Dots
    for (final p in points) {
      canvas.drawCircle(p, 4,
          Paint()..color = AppColors.neonPurple);
      canvas.drawCircle(
          p,
          2.5,
          Paint()
            ..color = AppColors.obsidian
            ..style = PaintingStyle.fill);
    }
  }

  @override
  bool shouldRepaint(_LineGraphPainter old) => old.data != data;
}

// ── Streak card ─────────────────────────────────────────────────────────────
class _StreakCard extends StatelessWidget {
  final int days;
  const _StreakCard({required this.days});

  @override
  Widget build(BuildContext context) => GlassContainer(
        padding: const EdgeInsets.all(16),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0x3300E5CC), Color(0x110B0F19)],
        ),
        borderColor: AppColors.tealDim,
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.tealDim,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Text('🔥',
                  style: TextStyle(fontSize: 24)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$days+ Days',
                    style: const TextStyle(
                        color: AppColors.teal,
                        fontSize: 24,
                        fontWeight: FontWeight.w800)),
                const Text('Longest streak',
                    style: TextStyle(
                        color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
            const Spacer(),
            const Icon(Icons.emoji_events_rounded,
                color: AppColors.teal, size: 32),
          ],
        ),
      );
}

// ── Expandable info section ────────────────────────────────────────────────
class _InfoSection extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color? iconColor;
  final List<Widget> children;

  const _InfoSection({
    required this.title,
    required this.icon,
    this.iconColor,
    required this.children,
  });

  @override
  State<_InfoSection> createState() => _InfoSectionState();
}

class _InfoSectionState extends State<_InfoSection> {
  bool _expanded = true;

  @override
  Widget build(BuildContext context) => GlassContainer(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            InkWell(
              onTap: () => setState(() => _expanded = !_expanded),
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                child: Row(
                  children: [
                    Icon(widget.icon,
                        size: 16,
                        color: widget.iconColor ?? AppColors.neonPurple),
                    const SizedBox(width: 8),
                    Text(widget.title,
                        style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Icon(
                      _expanded
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      color: AppColors.textMuted,
                    ),
                  ],
                ),
              ),
            ),
            if (_expanded) ...[
              const Divider(
                  height: 1, color: AppColors.glassBorder),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
                child: Column(children: widget.children),
              ),
            ],
          ],
        ),
      );
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            Text(label,
                style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500)),
            const SizedBox(width: 12),
            Expanded(
                child: Text(value,
                    style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 13),
                    textAlign: TextAlign.right)),
          ],
        ),
      );
}

class _ToggleRow extends StatelessWidget {
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow(this.label, this.value, this.onChanged);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Text(label,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 13)),
            const Spacer(),
            Switch(
              value: value,
              onChanged: onChanged,
              thumbColor: WidgetStateProperty.resolveWith((states) =>
                  states.contains(WidgetState.selected)
                      ? AppColors.neonPurple
                      : AppColors.textMuted),
              trackColor: WidgetStateProperty.resolveWith((states) =>
                  states.contains(WidgetState.selected)
                      ? AppColors.neonPurpleDim
                      : AppColors.glassBg),
            ),
          ],
        ),
      );
}
