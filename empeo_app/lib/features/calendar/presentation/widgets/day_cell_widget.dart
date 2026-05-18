import 'package:flutter/material.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';

class DayCellWidget extends StatelessWidget {
  final CalendarDay day;
  final VoidCallback onTap;
  final bool isToday;
  final DateTime today;

  const DayCellWidget({
    super.key,
    required this.day,
    required this.onTap,
    required this.today,
    this.isToday = false,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = _backgroundColor();
    final textColor = bgColor.computeLuminance() > 0.5
        ? Colors.black87
        : Colors.white;

    final todayColor = Theme.of(context).colorScheme.primary;
    final isPast = !isToday &&
        day.date.isBefore(DateTime(today.year, today.month, today.day));

    double opacity;
    if (!day.isCurrentMonth) {
      opacity = 0.4; 
    } else if (isPast) {
      opacity = 0.5; 
    } else {
      opacity = 1.0; 
    }

    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: opacity,
        child: Container(
          margin: const EdgeInsets.all(1.5),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(6),
            border: isToday
                ? Border.all(color: todayColor, width: 2)      
                : day.isHoliday
                    ? Border.all(color: Colors.red.shade300, width: 1.5) 
                    : day.shiftType == ShiftType.dayOff
                        ? Border.all(color: Colors.grey.shade200, width: 0.5) 
                        : null,
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  '${day.date.day}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isToday ? todayColor : textColor,
                  ),
                ),
              ),
              if (day.shiftLabel != null && day.shiftLabel!.isNotEmpty)
                Positioned(
                  bottom: 4,
                  left: 0,
                  right: 0,
                  child: Text(
                    day.shiftLabel!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                      color: isToday
                          ? todayColor
                          : textColor.withValues(alpha: 0.85),
                    ),
                  ),
                ),
              if (day.iconType != DayIconType.none)
                Positioned(
                  top: 2,
                  right: 2,
                  child: Icon(
                    _iconData(day.iconType),
                    size: 10,
                    color: isToday
                        ? todayColor
                        : textColor.withValues(alpha: 0.8),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Color _backgroundColor() {
    return CalendarDay.shiftColor(day.shiftType);
  }

  IconData _iconData(DayIconType type) {
    switch (type) {
      case DayIconType.document: return Icons.description_outlined;
      case DayIconType.clock:    return Icons.access_time;
      case DayIconType.warning:  return Icons.warning_amber;
      case DayIconType.check:    return Icons.check_circle_outline;
      case DayIconType.none:     return Icons.circle;
    }
  }
}