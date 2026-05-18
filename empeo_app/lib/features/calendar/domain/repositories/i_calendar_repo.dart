import '../entities/calendar_day.dart';
abstract class ICalendarRepo {
  Future<List<CalendarDay>> getMonthDays(int year, int month);
  Future<CalendarDay> getDayDetail(DateTime date);
}