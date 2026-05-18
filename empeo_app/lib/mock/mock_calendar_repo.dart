import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';
import 'package:empeo_app/features/calendar/domain/repositories/i_calendar_repo.dart';

class MockCalendarRepo implements ICalendarRepo {
  static final _holidays = <String>{
    '2025-01-01', '2025-04-06', '2025-04-13', '2025-04-14', '2025-04-15',
    '2025-05-01', '2025-05-05', '2025-06-03', '2025-07-28', '2025-08-12',
    '2025-10-13', '2025-10-23', '2025-12-05', '2025-12-10', '2025-12-31',
    '2026-01-01', '2026-04-06', '2026-04-13', '2026-04-14', '2026-04-15',
    '2026-05-01', '2026-05-05', '2026-06-03', '2026-07-28', '2026-08-12',
    '2026-10-13', '2026-10-23', '2026-12-05', '2026-12-10', '2026-12-31',
  };

  static final _leaves  = <String>{
    '2026-05-20',
    '2026-05-21',
  };

  @override
  Future<List<CalendarDay>> getMonthDays(int year, int month) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _buildMonthGrid(year, month);
  }

  @override
  Future<CalendarDay> getDayDetail(DateTime date) async {
    await Future.delayed(const Duration(milliseconds: 100));
    final days = _buildMonthGrid(date.year, date.month);
    return days.firstWhere(
      (d) => d.date.day == date.day &&
             d.date.month == date.month &&
             d.date.year == date.year,
      orElse: () => CalendarDay(date: date),
    );
  }

  List<CalendarDay> _buildMonthGrid(int year, int month) {
    final days = <CalendarDay>[];
    final firstDay = DateTime(year, month, 1);
    final startOffset = (firstDay.weekday - 1) % 7;

    for (int i = startOffset - 1; i >= 0; i--) {
      days.add(_buildDay(
        firstDay.subtract(Duration(days: i + 1)),
        isCurrentMonth: false,
      ));
    }

    final daysInMonth = DateTime(year, month + 1, 0).day;
    for (int d = 1; d <= daysInMonth; d++) {
      days.add(_buildDay(DateTime(year, month, d), isCurrentMonth: true));
    }

    final remaining = 42 - days.length;
    for (int i = 1; i <= remaining; i++) {
      days.add(_buildDay(DateTime(year, month + 1, i), isCurrentMonth: false));
    }

    return days;
  }

  CalendarDay _buildDay(DateTime date, {required bool isCurrentMonth}) {
    final key = '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
    final isHoliday = _holidays.contains(key);
    final isLeave = _leaves.contains(key);
    final isWeekend = date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;

    ShiftType shiftType;
    String shiftLabel;
    DayIconType iconType = DayIconType.none;

    if (isHoliday) {
      shiftType = ShiftType.holiday;
      shiftLabel = 'HOL';
    } else if (isLeave) {
      shiftType = ShiftType.leave;
      shiftLabel = 'LEAVE';
      iconType = DayIconType.document;
    } else if (isWeekend) {
      shiftType = ShiftType.dayOff;
      shiftLabel = 'OFF';
    } else {
      shiftType = ShiftType.none;
      shiftLabel = 'GO5';
    }

    return CalendarDay(
      date: date,
      shiftType: shiftType,
      iconType: iconType,
      isHoliday: isHoliday,
      isCurrentMonth: isCurrentMonth,
      shiftLabel: shiftLabel,
      note: shiftType == ShiftType.leave
          ? 'ลาพักร้อนประจำปี (อนุมัติแล้ว)'
          : shiftType == ShiftType.none
              ? 'GO5 - ${date.day}/${date.month}/${date.year}'
              : null,
    );
  }
}