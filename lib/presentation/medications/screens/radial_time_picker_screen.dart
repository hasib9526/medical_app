import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';

class RadialTimePickerScreen extends StatefulWidget {
  final TimeOfDay initial;
  final ValueChanged<TimeOfDay> onConfirm;

  const RadialTimePickerScreen({
    super.key,
    required this.initial,
    required this.onConfirm,
  });

  @override
  State<RadialTimePickerScreen> createState() => _RadialTimePickerScreenState();
}

class _RadialTimePickerScreenState extends State<RadialTimePickerScreen>
    with SingleTickerProviderStateMixin {
  late int _hour;
  late int _minute;
  bool _pickingHour = true;
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _hour = widget.initial.hour;
    _minute = widget.initial.minute;
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  void _onClockTap(Offset localPos, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final angle = atan2(localPos.dy - center.dy, localPos.dx - center.dx);
    final degrees = (angle * 180 / pi + 90 + 360) % 360;

    HapticFeedback.selectionClick();

    if (_pickingHour) {
      final h24 = (degrees / 30).round() % 12;
      setState(() {
        _hour = (_hour >= 12) ? h24 + 12 : h24;
        if (_hour == 12 && _hour >= 12) _hour = 12;
        if (_hour == 0 && _hour < 12) _hour = 0;
        _pickingHour = false;
      });
    } else {
      final m = ((degrees / 6).round()) % 60;
      setState(() => _minute = m);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Set Reminder Time',
            style: TextStyle(
                color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
        child: Column(
          children: [
            // ── Digital display ─────────────────────────
            GlassContainer(
              padding: const EdgeInsets.symmetric(vertical: 24),
              gradient: const LinearGradient(
                colors: [Color(0x337C4DFF), Color(0x110B0F19)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _TimeSegment(
                    value: _hour.toString().padLeft(2, '0'),
                    label: 'HH',
                    isActive: _pickingHour,
                    onTap: () => setState(() => _pickingHour = true),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: Text(' : ',
                        style: TextStyle(
                            color: AppColors.neonPurple,
                            fontSize: 36,
                            fontWeight: FontWeight.w300)),
                  ),
                  _TimeSegment(
                    value: _minute.toString().padLeft(2, '0'),
                    label: 'MM',
                    isActive: !_pickingHour,
                    onTap: () => setState(() => _pickingHour = false),
                  ),
                  const SizedBox(width: 12),
                  // AM/PM toggle
                  GestureDetector(
                    onTap: () => setState(
                        () => _hour = _hour >= 12 ? _hour - 12 : _hour + 12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        _AmPmLabel(label: 'AM', active: _hour < 12),
                        const SizedBox(height: 4),
                        _AmPmLabel(label: 'PM', active: _hour >= 12),
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // ── Radial clock ────────────────────────────
            Expanded(
              child: LayoutBuilder(builder: (context, constraints) {
                final size = Size(constraints.maxWidth,
                    min(constraints.maxHeight, constraints.maxWidth));
                return GestureDetector(
                  onTapDown: (d) => _onClockTap(d.localPosition, size),
                  onPanUpdate: (d) => _onClockTap(d.localPosition, size),
                  child: CustomPaint(
                    size: size,
                    painter: _ClockPainter(
                      hour: _hour,
                      minute: _minute,
                      pickingHour: _pickingHour,
                      pulseValue: _pulse.value,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),

            // ── Advanced options ─────────────────────────
            GlassContainer(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _OptionRow(
                    icon: Icons.snooze_rounded,
                    label: 'Snooze Duration',
                    trailing: const Text('5 min',
                        style: TextStyle(
                            color: AppColors.neonPurple,
                            fontSize: 13,
                            fontWeight: FontWeight.w600)),
                  ),
                  const Divider(height: 16, color: AppColors.glassBorder),
                  _OptionRow(
                    icon: Icons.music_note_rounded,
                    label: 'Custom Sound',
                    trailing: Switch(
                      value: false,
                      onChanged: (_) {},
                      thumbColor: WidgetStateProperty.all(AppColors.textMuted),
                      trackColor:
                          WidgetStateProperty.all(AppColors.glassBg),
                    ),
                  ),
                  const Divider(height: 16, color: AppColors.glassBorder),
                  _OptionRow(
                    icon: Icons.medication_rounded,
                    label: 'Refill Alert',
                    trailing: Switch(
                      value: true,
                      onChanged: (_) {},
                      thumbColor: WidgetStateProperty.resolveWith((s) =>
                          s.contains(WidgetState.selected)
                              ? AppColors.neonPurple
                              : AppColors.textMuted),
                      trackColor: WidgetStateProperty.resolveWith((s) =>
                          s.contains(WidgetState.selected)
                              ? AppColors.neonPurpleDim
                              : AppColors.glassBg),
                    ),
                  ),
                  const Divider(height: 16, color: AppColors.glassBorder),
                  _OptionRow(
                    icon: Icons.people_rounded,
                    label: 'Caregiver Alert',
                    trailing: Switch(
                      value: false,
                      onChanged: (_) {},
                      thumbColor: WidgetStateProperty.all(AppColors.textMuted),
                      trackColor:
                          WidgetStateProperty.all(AppColors.glassBg),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // ── Confirm button ───────────────────────────
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.neonPurple,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  widget.onConfirm(TimeOfDay(hour: _hour, minute: _minute));
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.check_rounded),
                label: Text(
                  'Set ${_hour.toString().padLeft(2, '0')}:${_minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Time segment widget ────────────────────────────────────────────────────
class _TimeSegment extends StatelessWidget {
  final String value;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _TimeSegment({
    required this.value,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: isActive ? AppColors.neonPurple : AppColors.textSecondary,
                fontSize: isActive ? 56 : 48,
                fontWeight: FontWeight.w800,
                letterSpacing: -2,
                height: 1,
              ),
              child: Text(value),
            ),
            const SizedBox(height: 4),
            Text(label,
                style: TextStyle(
                    color: isActive
                        ? AppColors.neonPurple
                        : AppColors.textMuted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1)),
          ],
        ),
      );
}

class _AmPmLabel extends StatelessWidget {
  final String label;
  final bool active;
  const _AmPmLabel({required this.label, required this.active});

  @override
  Widget build(BuildContext context) => Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active ? AppColors.neonPurple : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(label,
            style: TextStyle(
                color: active ? Colors.white : AppColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w700)),
      );
}

class _OptionRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget trailing;

  const _OptionRow(
      {required this.icon, required this.label, required this.trailing});

  @override
  Widget build(BuildContext context) => Row(
        children: [
          Icon(icon, size: 18, color: AppColors.neonPurple),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.textSecondary, fontSize: 13)),
          ),
          trailing,
        ],
      );
}

// ── Clock face painter ─────────────────────────────────────────────────────
class _ClockPainter extends CustomPainter {
  final int hour;
  final int minute;
  final bool pickingHour;
  final double pulseValue;

  _ClockPainter({
    required this.hour,
    required this.minute,
    required this.pickingHour,
    required this.pulseValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 16;

    // ── Outer ring ──────────────────────────────────────
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.glassBg
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = AppColors.glassBorder
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    // ── Tick marks ──────────────────────────────────────
    final tickPaint = Paint()
      ..color = AppColors.glassBorderBright
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 60; i++) {
      final angle = i * 6 * pi / 180 - pi / 2;
      final isMajor = i % 5 == 0;
      final outer = center + Offset(cos(angle), sin(angle)) * radius;
      final inner = center +
          Offset(cos(angle), sin(angle)) * (radius - (isMajor ? 14 : 7));
      canvas.drawLine(
          outer, inner, tickPaint..strokeWidth = isMajor ? 2 : 1);
    }

    // ── Numbers (hours or minutes) ───────────────────────
    final labels = pickingHour
        ? List.generate(12, (i) => (i + 1).toString())
        : List.generate(12, (i) => ((i * 5)).toString().padLeft(2, '0'));

    for (int i = 0; i < 12; i++) {
      final angle = (i + 1) * 30 * pi / 180 - pi / 2;
      final pos = center +
          Offset(cos(angle), sin(angle)) * (radius - 28);
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
          canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }

    // ── Selected hand ────────────────────────────────────
    final selAngle = pickingHour
        ? (hour % 12) * 30 * pi / 180 - pi / 2
        : minute * 6 * pi / 180 - pi / 2;
    final handLen = radius - 28;
    final handEnd = center + Offset(cos(selAngle), sin(selAngle)) * handLen;

    // Pulse glow
    canvas.drawCircle(
      handEnd,
      12 + 4 * pulseValue,
      Paint()
        ..color =
            AppColors.neonPurple.withValues(alpha: 0.2 * (1 - pulseValue)),
    );

    // Hand line
    canvas.drawLine(
      center,
      handEnd,
      Paint()
        ..color = AppColors.neonPurple
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );

    // Center dot
    canvas.drawCircle(center, 6,
        Paint()..color = AppColors.neonPurple);

    // Thumb
    canvas.drawCircle(
      handEnd,
      10,
      Paint()
        ..color = AppColors.neonPurple
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      handEnd,
      4,
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(_ClockPainter old) =>
      old.hour != hour ||
      old.minute != minute ||
      old.pickingHour != pickingHour ||
      old.pulseValue != pulseValue;
}
