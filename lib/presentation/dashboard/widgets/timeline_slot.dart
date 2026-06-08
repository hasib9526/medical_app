import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/glass_container.dart';
import '../../../domain/entities/alarm_entity.dart';
import '../providers/dashboard_providers.dart';

class TimelineSlot extends StatelessWidget {
  final AlarmTimelineSlot slot;

  const TimelineSlot({super.key, required this.slot});

  @override
  Widget build(BuildContext context) {
    final Color accentColor = slot.isPast
        ? AppColors.taken
        : slot.isCurrent
            ? AppColors.neonPurple
            : AppColors.textMuted;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Timeline spine ─────────────────────────────
          SizedBox(
            width: 52,
            child: Column(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: accentColor.withValues(alpha: 0.4), width: 1),
                  ),
                  child: Center(
                    child: Text(slot.icon, style: const TextStyle(fontSize: 18)),
                  ),
                ),
                if (slot.alarms.length > 1)
                  Container(
                    width: 2,
                    height: 24,
                    margin: const EdgeInsets.only(top: 4),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          accentColor.withValues(alpha: 0.5),
                          Colors.transparent
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // ── Cards ─────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Slot label
                Padding(
                  padding: const EdgeInsets.only(bottom: 8, top: 6),
                  child: Text(slot.label,
                      style: TextStyle(
                          color: accentColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.8)),
                ),
                ...slot.alarms.map((alarm) => _AlarmCard(
                      alarm: alarm,
                      accentColor: accentColor,
                      isPast: slot.isPast,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AlarmCard extends StatefulWidget {
  final AlarmEntity alarm;
  final Color accentColor;
  final bool isPast;

  const _AlarmCard({
    required this.alarm,
    required this.accentColor,
    required this.isPast,
  });

  @override
  State<_AlarmCard> createState() => _AlarmCardState();
}

class _AlarmCardState extends State<_AlarmCard> {
  bool _taken = false;

  String get _timeLabel {
    final h = widget.alarm.scheduledHour.toString().padLeft(2, '0');
    final m = widget.alarm.scheduledMinute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  String get _mealLabel => switch (widget.alarm.mealTiming) {
        MealTiming.beforeBreakfast => 'Before Breakfast',
        MealTiming.afterBreakfast => 'After Breakfast',
        MealTiming.beforeLunch => 'Before Lunch',
        MealTiming.afterLunch => 'After Lunch',
        MealTiming.beforeDinner => 'Before Dinner',
        MealTiming.afterDinner => 'After Dinner',
        MealTiming.bedtime => 'Bedtime',
      };

  @override
  Widget build(BuildContext context) {
    final taken = _taken || widget.isPast;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GlassContainer(
        padding: const EdgeInsets.all(14),
        borderRadius: 16,
        borderColor: taken
            ? AppColors.taken.withValues(alpha: 0.3)
            : widget.accentColor.withValues(alpha: 0.2),
        child: Row(
          children: [
            // Medicine icon
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    widget.accentColor.withValues(alpha: 0.3),
                    widget.accentColor.withValues(alpha: 0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.medication_rounded,
                  color: widget.accentColor, size: 22),
            ),
            const SizedBox(width: 12),

            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.alarm.dosageAmount,
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700)),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Text(_timeLabel,
                          style: TextStyle(
                              color: widget.accentColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600)),
                      const SizedBox(width: 6),
                      Text('·',
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 12)),
                      const SizedBox(width: 6),
                      Text(_mealLabel,
                          style: const TextStyle(
                              color: AppColors.textMuted, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            // Taken toggle button
            GestureDetector(
              onTap: () => setState(() => _taken = !_taken),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  gradient: taken
                      ? const LinearGradient(
                          colors: [AppColors.taken, Color(0xFF00A57A)])
                      : null,
                  color: taken ? null : AppColors.glassBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: taken
                        ? AppColors.taken
                        : AppColors.glassBorderBright,
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      taken
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: taken ? Colors.white : AppColors.textMuted,
                      size: 14,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      taken ? 'Taken' : 'Take',
                      style: TextStyle(
                        color: taken ? Colors.white : AppColors.textMuted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
