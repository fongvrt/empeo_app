import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/core/i18n/language_provider.dart';
import 'package:empeo_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:empeo_app/features/auth/presentation/widgets/language_selector.dart';

class InvitationScreen extends ConsumerStatefulWidget {
  const InvitationScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _InvitationScreenState();
}

class _InvitationScreenState extends ConsumerState<InvitationScreen> {
  final _codeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _onConfirm() async {
    if (!_formKey.currentState!.validate()) return;
    
    await ref.read(authProvider.notifier).validateCode(
          _codeController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final s = ref.watch(stringsProvider);

    // ดักฟังการเปลี่ยนสเต็ปเพื่อทำหน้าที่ Navigation สลับหน้าจอไปยังหน้าล็อกอิน
    ref.listen(authProvider, (prev, next) {
      if (next.step == AuthStep.signIn) {
        Navigator.of(context).pushNamed('/sign-in');
      }
    });

    return Scaffold(
      appBar: AppBar(
        actions: const [
          LanguageSelector(),
          SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _EmpeoLogo(),
                const SizedBox(height: 48),
                Text(
                  s.inviteSubtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
                const SizedBox(height: 32),
                TextFormField(
                  controller: _codeController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(hintText: s.inviteHint),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return s.inviteError;
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                if (authState.error != null)
                  Text(
                    authState.error!,
                    style: const TextStyle(color: Colors.red, fontSize: 13),
                  ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: authState.isLoading ? null : _onConfirm,
                    child: authState.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(s.confirm),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pushNamed('/sign-in'),
                  child: Text(s.skip),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmpeoLogo extends StatelessWidget {
  const _EmpeoLogo();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.people, size: 40, color: Colors.orange.shade700),
        ),
        const SizedBox(height: 12),
        Text(
          'empeo',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.orange.shade700,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}