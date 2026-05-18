import 'package:flutter/material.dart';

class PinNumpad extends StatelessWidget {
  final void Function(String digit) onDigitPressed;
  final VoidCallback onBackspace;

  const PinNumpad({
    super.key,
    required this.onDigitPressed,
    required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3, 
      shrinkWrap: true,  
      physics: const NeverScrollableScrollPhysics(), 
      childAspectRatio: 1.4, 
      children: [
        ...List.generate(9, (i) => _DigitKey(
              label: '${i + 1}',
              onTap: () => onDigitPressed('${i + 1}'),
            )),
        const SizedBox.shrink(), 
        _DigitKey(label: '0', onTap: () => onDigitPressed('0')),
        _BackspaceKey(onTap: onBackspace),
      ],
    );
  }
}

class _DigitKey extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _DigitKey({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40), 
      child: Center(
        child: Text(
          label,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}

class _BackspaceKey extends StatelessWidget {
  final VoidCallback onTap;

  const _BackspaceKey({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: const Center(
        child: Icon(Icons.backspace_outlined, size: 24), 
      ),
    );
  }
}