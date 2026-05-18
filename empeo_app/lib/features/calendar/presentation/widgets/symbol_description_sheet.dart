import 'package:flutter/material.dart';

class _SymbolItem {
  final IconData icon;
  final Color iconBg;
  final String label;

  const _SymbolItem({
    required this.icon,
    required this.iconBg,
    required this.label,
  });
}

const _symbols = [
  _SymbolItem(icon: Icons.warning_amber_rounded,   iconBg: Color(0xFFE53935), label: 'สถานะการทำงานผิดปกติ'),
  _SymbolItem(icon: Icons.access_time,             iconBg: Color(0xFF757575), label: 'ทำงานล่วงเวลา'),
  _SymbolItem(icon: Icons.description_outlined,    iconBg: Color(0xFF424242), label: 'เอกสาร'),
  _SymbolItem(icon: Icons.calendar_today_outlined, iconBg: Color(0xFF5C6BC0), label: 'กิจกรรม'),
  _SymbolItem(icon: Icons.campaign_outlined,       iconBg: Color(0xFFE57373), label: 'ประกาศ'),
  _SymbolItem(icon: Icons.swap_horiz,              iconBg: Color(0xFF26A69A), label: 'สลับกะ'),
  _SymbolItem(icon: Icons.people_outline,          iconBg: Color(0xFF5C6BC0), label: 'สัมภาษณ์'),
  _SymbolItem(icon: Icons.cake_outlined,           iconBg: Color(0xFFEC407A), label: 'วันเกิด'),
  _SymbolItem(icon: Icons.star_outline,            iconBg: Color(0xFFFFA726), label: 'เริ่มงานวันแรก'),
  _SymbolItem(icon: Icons.flag_outlined,           iconBg: Color(0xFFEF5350), label: 'วันสุดท้ายทำงาน'),
];

class SymbolDescriptionSheet extends StatelessWidget {
  const SymbolDescriptionSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, 
      builder: (_) => const SymbolDescriptionSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.7,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)), 
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, 
        children: [
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
            child: Row(
              children: [
                Text(
                  'คำอธิบายสัญลักษณ์',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close, size: 20),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          const Divider(height: 1), 
          Flexible(
            child: ListView.builder(
              shrinkWrap: true, 
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: _symbols.length,
              itemBuilder: (_, i) => _SymbolRow(item: _symbols[i]), 
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Symbol Row Component ─────────────────────────────────────────────────────
class _SymbolRow extends StatelessWidget {
  final _SymbolItem item;

  const _SymbolRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: item.iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 14),
          Text(
            item.label,
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }
}