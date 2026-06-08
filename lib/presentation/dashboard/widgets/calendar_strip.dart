import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../providers/dashboard_providers.dart';

class CalendarStrip extends ConsumerWidget {
  const CalendarStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final now = DateTime.now();

    // Show 14 days: 7 past + today + 6 future
    final days = List.generate(
        14, (i) => now.subtract(Duration(days: 7 - i)));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Month header
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Text(
                DateFormat('MMMM yyyy').format(selectedDate),
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textMuted, size: 18),
            ],
          ),
        ),

        // Day scroll
        SizedBox(
          height: 78,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: days.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final day = days[i];
              final isSelected = _isSameDay(day, selectedDate);
              final isToday = _isSameDay(day, now);
              final isPast = day.isBefore(DateTime(now.year, now.month, now.day));

              return _DayCell(
                date: day,
                isSelected: isSelected,
                isToday: isToday,
                isPast: isPast,
                onTap: () => ref
                    .read(selectedDateProvider.notifier)
                    .state = day,
              );
            },
          ),
        ),
      ],
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

class _DayCell extends StatelessWidget {
  final DateTime date;
  final bool isSelected;
  final bool isToday;
  final bool isPast;
  final VoidCallback onTap;

  const _DayCell({
    required this.date,
    required this.isSelected,
    required this.isToday,
    required this.isPast,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final dayLabel = DateFormat('E').format(date).substring(0, 2).toUpperCase();
    final dayNum = date.day.toString();

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 52,
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.neonPurple, Color(0xFF5B2FD4)],
                )
              : null,
          color: isSelected ? null : AppColors.glassBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? AppColors.neonPurple
                : isToday
                    ? AppColors.neonPurpleDim
                    : AppColors.glassBorder,
            width: isToday && !isSelected ? 1.5 : 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(dayLabel,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.8)
                      : AppColors.textMuted,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                )),
            const SizedBox(height: 4),
            Text(dayNum,
                style: TextStyle(
                  color: isSelected
                      ? Colors.white
                      : isToday
                          ? AppColors.neonPurpleLight
                          : isPast
                              ? AppColors.textMuted
                              : AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  height: 1,
                )),
            const SizedBox(height: 6),
            // Compliance dot
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isPast
                    ? AppColors.taken
                    : isToday
                        ? AppColors.upcoming
                        : Colors.transparent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
