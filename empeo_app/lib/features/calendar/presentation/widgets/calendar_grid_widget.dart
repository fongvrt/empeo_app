import 'package:flutter/material.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';
import 'package:empeo_app/features/calendar/presentation/widgets/day_cell_widget.dart';

class CalendarGridWidget extends StatelessWidget {
  final List<CalendarDay> days;
  final void Function(CalendarDay) onDayTap;
  final DateTime today;

  const CalendarGridWidget({
    super.key,
    required this.days,
    required this.onDayTap,
    required this.today,
  });

  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: _weekdays.map((d) {
            final isWeekend = d == 'Sat' || d == 'Sun';
            return Expanded(
              child: Center(
                child: Text(
                  d,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isWeekend
                        ? Colors.red.shade400
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 4),
        GridView.count(
          crossAxisCount: 7, 
          shrinkWrap: true,  
          physics: const NeverScrollableScrollPhysics(), 
          childAspectRatio: 0.85, 
          children: days.map((day) {
            final isToday =
                day.date.day == today.day &&
                day.date.month == today.month &&
                day.date.year == today.year;

            return DayCellWidget(
              day: day,
              isToday: isToday,
              today: today,  
              onTap: () => onDayTap(day),
            );
          }).toList(),
        ),
      ],
    );
  }
}