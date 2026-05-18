import 'package:flutter/material.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';

class ScheduleItem {
  final String time;
  final String title;
  final Color color;

  const ScheduleItem({
    required this.time,
    required this.title,
    required this.color,
  });
}

List<ScheduleItem> mockSchedule(CalendarDay day) {
  switch (day.shiftType) {
    case ShiftType.none: 
      return [
        ScheduleItem(time: '9:00 - 18:00', title: 'Internship MobileDeveloper', color: const Color(0xFFEC407A)),
      ];
    case ShiftType.leave: 
      return [
        ScheduleItem(time: 'All Day', title: 'Leave', color: const Color(0xFFBA68C8)),
      ];
    case ShiftType.holiday: 
      return [
        ScheduleItem(time: 'All Day', title: 'วันหยุดนักขัตฤกษ์', color: const Color(0xFFE57373)),
      ];
    case ShiftType.dayOff: 
      return [
        ScheduleItem(time: 'All Day', title: 'Day Off', color: const Color(0xFF81C784)),
      ];
  }
}

class ScheduleListWidget extends StatelessWidget {
  final CalendarDay day;

  const ScheduleListWidget({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    final items = mockSchedule(day); 
    final dateStr = '${_weekdayName(day.date.weekday)} ${day.date.day} ${_monthName(day.date.month)}';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: Row(
            children: [
              Text(dateStr, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const Spacer(),
              if (day.shiftType == ShiftType.none)
                Text(
                  'เข้างาน 08:00',
                  style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant),
                ),
            ],
          ),
        ),
        const Divider(height: 1), 
        if (items.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'ไม่มีตารางงาน',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant, fontSize: 13),
            ),
          )
        else
          ...items.map((item) => _ScheduleRow(item: item)), 
      ],
    );
  }

  String _weekdayName(int weekday) {
    const names = ['', 'จ.', 'อ.', 'พ.', 'พฤ.', 'ศ.', 'ส.', 'อา.'];
    return names[weekday];
  }

  String _monthName(int month) {
    const names = [
      '', 'ม.ค.', 'ก.พ.', 'มี.ค.', 'เม.ย.', 'พ.ค.', 'มิ.ย.',
      'ก.ค.', 'ส.ค.', 'ก.ย.', 'ต.ค.', 'พ.ย.', 'ธ.ค.'
    ];
    return names[month];
  }
}

// ── Schedule Row Component ───────────────────────────────────────────────────
class _ScheduleRow extends StatelessWidget {
  final ScheduleItem item;
  const _ScheduleRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              item.time,
              style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 4,
            height: 36,
            decoration: BoxDecoration(
              color: item.color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(item.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
          ),
        ],
      ),
    );
  }
}