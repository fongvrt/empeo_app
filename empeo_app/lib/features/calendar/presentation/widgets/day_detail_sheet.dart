import 'package:flutter/material.dart';
import 'package:empeo_app/features/calendar/domain/entities/calendar_day.dart';

class DayDetailSheet extends StatelessWidget {
  final CalendarDay day;
  final VoidCallback onClose;

  const DayDetailSheet({super.key, required this.day, required this.onClose});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.35, 
      minChildSize: 0.2,     
      maxChildSize: 0.7,     
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), 
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 10,
                offset: const Offset(0, -2), 
              ),
            ],
          ),
          child: ListView(
            controller: scrollController, 
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: CalendarDay.shiftColor(day.shiftType), 
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _formatDate(day.date),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: onClose,
                  ),
                ],
              ),
              const Divider(),
              _DetailRow(
                icon: Icons.work_outline,
                label: 'ประเภท',
                value: _shiftName(day.shiftType),
              ),
              const SizedBox(height: 8),
              if (day.isHoliday)
                _DetailRow(
                  icon: Icons.celebration_outlined,
                  label: 'วันหยุด',
                  value: 'วันหยุดนักขัตฤกษ์',
                  valueColor: Colors.red.shade400, 
                ),
              if (day.note != null) ...[
                const SizedBox(height: 8),
                _DetailRow(
                  icon: Icons.notes,
                  label: 'หมายเหตุ',
                  value: day.note!,
                ),
              ],
              const SizedBox(height: 24),
            ],
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      '', 'มกราคม', 'กุมภาพันธ์', 'มีนาคม', 'เมษายน',
      'พฤษภาคม', 'มิถุนายน', 'กรกฎาคม', 'สิงหาคม',
      'กันยายน', 'ตุลาคม', 'พฤศจิกายน', 'ธันวาคม',
    ];
    return '${date.day} ${months[date.month]} ${date.year + 543}';
  }

  String _shiftName(ShiftType type) {
    switch (type) {
      case ShiftType.none:    return 'วันทำงาน GO5';
      case ShiftType.dayOff:  return 'วันหยุด (OFF)';
      case ShiftType.holiday: return 'วันหยุดนักขัตฤกษ์';
      case ShiftType.leave:   return 'ลางาน';
    }
  }
}

// ── Shared Detail Row Component ──────────────────────────────────────────────
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, 
      children: [
        Icon(icon, size: 18, color: Colors.grey.shade500),
        const SizedBox(width: 10),
        SizedBox(
          width: 80, 
          child: Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade500)),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: valueColor ?? Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}