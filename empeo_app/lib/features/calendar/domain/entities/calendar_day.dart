import 'package:flutter/material.dart';

enum ShiftType {
  dayOff,  
  leave,   
  holiday, 
  none,    
}

enum DayIconType {
  document, 
  clock,    
  warning,  
  check,    
  none,     
}

class CalendarDay {
  final DateTime date;
  final ShiftType shiftType;
  final DayIconType iconType;
  final bool isHoliday;
  final bool isCurrentMonth; 
  final String? shiftLabel;  
  final String? note;        

  const CalendarDay({
    required this.date,
    this.shiftType = ShiftType.none,
    this.iconType = DayIconType.none,
    this.isHoliday = false,
    this.isCurrentMonth = true,
    this.shiftLabel,
    this.note,
  });

  static Color shiftColor(ShiftType type) {
    switch (type) {
      case ShiftType.none:    return const Color(0xFFE05A2B); 
      case ShiftType.dayOff:  return const Color.fromARGB(255, 255, 255, 255); 
      case ShiftType.holiday: return const Color(0xFFE57373); 
      case ShiftType.leave:   return const Color(0xFFBA68C8); 
    }
  }
}