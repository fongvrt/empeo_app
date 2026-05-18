import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/core/i18n/language_provider.dart';

class AppLanguage {
  final String code;  
  final String label; 
  final String flag;  

  const AppLanguage({
    required this.code,
    required this.label,
    required this.flag,
  });
}

const appLanguages = [
  AppLanguage(code: 'en', label: 'English', flag: '🇬🇧'),
  AppLanguage(code: 'th', label: 'ไทย', flag: '🇹🇭'),
];

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final langCode = ref.watch(languageProvider);
    final selected = appLanguages.firstWhere(
      (l) => l.code == langCode,
      orElse: () => appLanguages[0], 
    );

    void onTap() {
      final renderBox = context.findRenderObject() as RenderBox;
      final offset = renderBox.localToGlobal(Offset.zero);
      final size = renderBox.size;

      showMenu<AppLanguage>(
        context: context,
        position: RelativeRect.fromLTRB(
          offset.dx,
          offset.dy + size.height,
          offset.dx + size.width,
          0,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        items: appLanguages.map((lang) {
          return PopupMenuItem<AppLanguage>(
            value: lang,
            child: Row(
              children: [
                Text(lang.flag, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(
                  lang.label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: selected.code == lang.code
                        ? FontWeight.w600
                        : FontWeight.normal,
                    color: selected.code == lang.code
                        ? Colors.orange.shade700
                        : null,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ).then((lang) {
        if (lang != null) {
          ref.read(languageProvider.notifier).setLanguage(lang.code);
        }
      });
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(selected.flag, style: const TextStyle(fontSize: 20)), 
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey.shade600),
          ],
        ),
      ),
    );
  }
}