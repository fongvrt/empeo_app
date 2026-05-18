import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/core/i18n/language_provider.dart';
import 'package:empeo_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:empeo_app/features/auth/presentation/widgets/pin_numpad.dart';

class PinSetupScreen extends ConsumerStatefulWidget {
  const PinSetupScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PinSetupScreenState();
}

class _PinSetupScreenState extends ConsumerState<PinSetupScreen> {
  final List<String> _pin = [];
  static const int _pinLength = 6;

  void _onDigitPressed(String digit) {
    if (_pin.length >= _pinLength) return;
    setState(() => _pin.add(digit));
    
    if (_pin.length == _pinLength) _savePin();
  }

  void _onBackspace() {
    if (_pin.isEmpty) return;
    setState(() => _pin.removeLast());
  }

  Future<void> _savePin() async {
    await ref.read(authProvider.notifier).savePin(_pin.join());
    
    if (ref.read(authProvider).error != null) {
      setState(() => _pin.clear());
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final s = ref.watch(stringsProvider);

    ref.listen(authProvider, (prev, next) {
      if (next.step == AuthStep.authenticated) {
        Navigator.of(context).pushReplacementNamed('/home');
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            Text(
              s.pinTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                s.pinSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 32),
            _LockCircleIcon(filled: _pin.length, total: _pinLength),
            const SizedBox(height: 20),
            Text(
              s.pinEnter,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 20),
            _PinDots(filled: _pin.length, total: _pinLength),
            const SizedBox(height: 12),
            if (authState.isLoading)
              const CircularProgressIndicator(strokeWidth: 2)
            else if (authState.error != null)
              Text(
                authState.error!,
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: PinNumpad(
                onDigitPressed: _onDigitPressed,
                onBackspace: _onBackspace,
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ── Lock Circle Icon ──────────────────────────────────────────────────────────
class _LockCircleIcon extends StatelessWidget {
  final int filled; 
  final int total;  

  const _LockCircleIcon({required this.filled, required this.total});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomPaint(
            size: const Size(90, 90),
            painter: _ArcPainter(
              progress: 1.0,
              color: Colors.grey.shade200,
              isBackground: true,
            ),
          ),
          CustomPaint(
            size: const Size(90, 90),
            painter: _ArcPainter(
              progress: filled / total,
              color: Colors.orange.shade300,
            ),
          ),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.lock_rounded, color: Colors.orange.shade600, size: 28),
          ),
        ],
      ),
    );
  }
}

// ── Arc Painter ───────────────────────────────────────────────────────────────
class _ArcPainter extends CustomPainter {
  final double progress; 
  final Color color;
  final bool isBackground; 

  _ArcPainter({
    required this.progress,
    required this.color,
    this.isBackground = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final rect = Rect.fromLTWH(4, 4, size.width - 8, size.height - 8);

    if (isBackground) {
      canvas.drawArc(rect, -1.57, 6.28, false, paint);
    } else {
      // เริ่มต้นที่มุม -1.57 เรเดียน (-90 องศา) เพื่อให้เส้นเริ่มวิ่งจากตำแหน่ง 12 นาฬิกาด้านบนสุด
      canvas.drawArc(rect, -1.57, 6.28 * progress, false, paint);
    }
  }

  @override
  bool shouldRepaint(_ArcPainter old) => old.progress != progress;
}

// ── PIN Dots ──────────────────────────────────────────────────────────────────
class _PinDots extends StatelessWidget {
  final int filled;
  final int total;
  const _PinDots({required this.filled, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isFilled = i < filled;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isFilled ? Colors.orange.shade700 : Colors.transparent,
            border: Border.all(
              color: isFilled ? Colors.orange.shade700 : Colors.grey.shade400,
              width: 1.5,
            ),
          ),
        );
      }),
    );
  }
}