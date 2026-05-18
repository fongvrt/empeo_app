import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'app_strings.dart';

// ── 1. Language Notifier ─────────────────────────────────────────────────────
class LanguageNotifier extends Notifier<String> {
  @override
  String build() => 'en'; 

  void setLanguage(String code) => state = code;
}

// ── 2. Localization Providers ────────────────────────────────────────────────
final languageProvider = NotifierProvider<LanguageNotifier, String>(
  LanguageNotifier.new,
);

// ดึงข้อมูลชุดคำภาษา (AppStrings) อัปเดตผูกตามภาษาปัจจุบันที่ถูกเลือกอยู่
final stringsProvider = Provider<AppStrings>((ref) {
  final lang = ref.watch(languageProvider);
  return AppStrings(lang);
});