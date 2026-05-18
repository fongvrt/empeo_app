import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';
import 'package:empeo_app/features/calendar/presentation/providers/calendar_provider.dart';
import 'package:empeo_app/features/calendar/presentation/widgets/calendar_grid_widget.dart';
import 'package:empeo_app/features/calendar/presentation/widgets/day_detail_sheet.dart';
import 'package:empeo_app/features/calendar/presentation/widgets/symbol_description_sheet.dart';
import 'package:empeo_app/features/calendar/presentation/widgets/schedule_list_widget.dart';

class CalendarScreen extends ConsumerWidget {
  const CalendarScreen({super.key});

  static const _thaiMonths = [
    '', 'มกราคม', 'กุมภาพันธ์', 'มีนาคม', 'เมษายน',
    'พฤษภาคม', 'มิถุนายน', 'กรกฎาคม', 'สิงหาคม',
    'กันยายน', 'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(calendarProvider);
    final buddhistYear = state.year + 543;
    final monthName = _thaiMonths[state.month];

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // ── Header ───────────────────────────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () => ref.read(calendarProvider.notifier).previousMonth(),
                      ),
                      Expanded(
                        child: Text(
                          '$monthName $buddhistYear',
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () => ref.read(calendarProvider.notifier).nextMonth(),
                      ),
                      Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE53935),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          padding: EdgeInsets.zero,
                          icon: const Icon(Icons.question_mark, color: Colors.white, size: 16),
                          onPressed: () => SymbolDescriptionSheet.show(context),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.add,
                          size: 18,
                          color: Theme.of(context).colorScheme.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ),
                ),

                // ── Legend ───────────────────────────────────────────────────
                const _ShiftLegend(),
                const SizedBox(height: 8),

                // ── Calendar Grid ────────────────────────────────────────────
                state.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: CalendarGridWidget(
                          days: state.days,
                          today: state.today,
                          onDayTap: (day) => ref.read(calendarProvider.notifier).selectDay(day),
                        ),
                      ),

                const SizedBox(height: 8),

                // ── Schedule List ────────────────────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    child: ScheduleListWidget(
                      day: state.selectedDay ??
                          state.days.firstWhere(
                            (d) =>
                                d.date.day == state.today.day &&
                                d.date.month == state.today.month &&
                                d.date.year == state.today.year,
                            orElse: () => state.days.isNotEmpty
                                ? state.days[0]
                                : CalendarDay(date: state.today),
                          ),
                    ),
                  ),
                ),
              ],
            ),

            // ── Backdrop Overlay ─────────────────────────────────────────────
            if (state.selectedDay != null)
              Positioned.fill(
                child: GestureDetector(
                  onTap: () => ref.read(calendarProvider.notifier).clearSelected(),
                  child: Container(color: Colors.black.withValues(alpha: 0.3)),
                ),
              ),

            // ── Day Detail Bottom Sheet ──────────────────────────────────────
            if (state.selectedDay != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: MediaQuery.of(context).size.height * 0.5,
                child: DayDetailSheet(
                  day: state.selectedDay!,
                  onClose: () => ref.read(calendarProvider.notifier).clearSelected(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ── Shift Legend Component ───────────────────────────────────────────────────
class _ShiftLegend extends StatelessWidget {
  const _ShiftLegend();

  static const _items = [
    (ShiftType.leave,     'ลา'),
    (ShiftType.dayOff,    'หยุด'),
    (ShiftType.holiday,   'นักขัตฤกษ์'),
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 28,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: _items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final (type, label) = _items[i];
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: CalendarDay.shiftColor(type),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}