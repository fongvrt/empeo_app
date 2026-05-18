import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ── 1. Theme Notifier ────────────────────────────────────────────────────────
class ThemeNotifier extends Notifier<ThemeMode> {
  @override
  // ค่าเริ่มต้นให้เปิดแอปมาแล้วอิงตามตั้งค่าของเครื่องผู้ใช้ (System)
  ThemeMode build() => ThemeMode.system;

  // ฟังก์ชันกดสลับโหมดแบบด่วน (ถ้าเป็น Dark อยู่จะเปลี่ยนเป็น Light / ถ้าเป็นโหมดอื่นจะปรับเป็น Dark)
  void toggle() {
    state = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
  }

  void setLight() => state = ThemeMode.light;
  void setDark() => state = ThemeMode.dark;
  void setSystem() => state = ThemeMode.system;
}

// ── 2. Theme Providers ───────────────────────────────────────────────────────
final themeProvider = NotifierProvider<ThemeNotifier, ThemeMode>(
  ThemeNotifier.new,
);

// ตรวจสอบสถานะการเปิดใช้งาน Dark Mode โดยคำนวณร่วมกับค่าความสว่างของระบบเครื่อง (System)
final isDarkModeProvider = Provider<bool>((ref) {
  final mode = ref.watch(themeProvider);
  
  // ถ้าตั้งค่าแอปไว้ให้เปลี่ยนตามเครื่อง (System) ต้องไปดึงค่าความสว่างของระบบปฏิบัติการมาเช็ก
  if (mode == ThemeMode.system) {
    return WidgetsBinding.instance.window.platformBrightness == Brightness.dark;
  }
  return mode == ThemeMode.dark;
});
