import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';
import 'package:empeo_app/features/calendar/domain/repositories/i_calendar_repo.dart';
import 'package:empeo_app/features/calendar/domain/usecases/calendar_usecases.dart';
import 'package:empeo_app/mock/mock_calendar_repo.dart';

// ── 1. Data & Use Case Providers ─────────────────────────────────────────────
final calendarRepoProvider = Provider<ICalendarRepo>(
  (ref) => MockCalendarRepo(),
);

final getMonthDaysProvider = Provider(
  (ref) => GetMonthDays(ref.read(calendarRepoProvider)),
);
final getDayDetailProvider = Provider(
  (ref) => GetDayDetail(ref.read(calendarRepoProvider)),
);

// ── 2. Calendar State ────────────────────────────────────────────────────────
class CalendarState {
  final int year;
  final int month;
  final List<CalendarDay> days; 
  final CalendarDay? selectedDay; 
  final bool isLoading;
  final DateTime today; 

  CalendarState({
    required this.year,
    required this.month,
    this.days = const [],
    this.selectedDay,
    this.isLoading = false,
    DateTime? today,
  }) : today = today ?? DateTime.now(); 

  // ตรวจสอบเงื่อนไขวันปัจจุบันโดยเปรียบเทียบเฉพาะ วัน/เดือน/ปี
  bool isToday(DateTime date) =>
      date.day == today.day &&
      date.month == today.month &&
      date.year == today.year;

  CalendarState copyWith({
    int? year,
    int? month,
    List<CalendarDay>? days,
    CalendarDay? selectedDay,
    bool? isLoading,
    bool clearSelected = false,
  }) {
    return CalendarState(
      year: year ?? this.year,
      month: month ?? this.month,
      days: days ?? this.days,
      selectedDay: clearSelected ? null : (selectedDay ?? this.selectedDay),
      isLoading: isLoading ?? this.isLoading,
      today: this.today,
    );
  }
}

// ── 3. Calendar Notifier ─────────────────────────────────────────────────────
class CalendarNotifier extends Notifier<CalendarState> {
  @override
  CalendarState build() {
    final now = DateTime.now();
    Future.microtask(() => loadMonth(now.year, now.month));
    return CalendarState(year: now.year, month: now.month, isLoading: true);
  }

  Future<void> loadMonth(int year, int month) async {
    state = state.copyWith(isLoading: true);
    final days = await ref.read(getMonthDaysProvider).call(year, month);
    state = state.copyWith(
        year: year, month: month, days: days, isLoading: false);
  }

  void previousMonth() {
    final d = DateTime(state.year, state.month - 1);
    loadMonth(d.year, d.month);
  }

  void nextMonth() {
    final d = DateTime(state.year, state.month + 1);
    loadMonth(d.year, d.month);
  }

  void selectDay(CalendarDay day) {
    state = state.copyWith(selectedDay: day);
  }

  void clearSelected() {
    state = state.copyWith(clearSelected: true);
  }
}

// ── 4. Global Provider ────────────────────────────────────────────────────────
final calendarProvider = NotifierProvider<CalendarNotifier, CalendarState>(
  CalendarNotifier.new,
);