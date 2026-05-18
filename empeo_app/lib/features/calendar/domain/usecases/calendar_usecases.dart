import '../entities/calendar_day.dart';
import '../repositories/i_calendar_repo.dart';

class GetMonthDays {
  final ICalendarRepo _repo;
  GetMonthDays(this._repo);

  Future<List<CalendarDay>> call(int year, int month) =>
      _repo.getMonthDays(year, month);
}

class GetDayDetail {
  final ICalendarRepo _repo;
  GetDayDetail(this._repo);

  Future<CalendarDay> call(DateTime date) => _repo.getDayDetail(date);
}