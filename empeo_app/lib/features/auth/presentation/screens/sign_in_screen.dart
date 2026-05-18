import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/core/i18n/language_provider.dart';
import 'package:empeo_app/features/auth/presentation/providers/auth_provider.dart';
import 'package:empeo_app/features/auth/presentation/widgets/language_selector.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true; 

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _onSignIn() async {
    if (!_formKey.currentState!.validate()) return;
    
    await ref.read(authProvider.notifier).signIn(
          _emailController.text.trim(),
          _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final s = ref.watch(stringsProvider);

    ref.listen(authProvider, (prev, next) {
      if (next.step == AuthStep.pinSetup) {
        Navigator.of(context).pushNamed('/pin-setup');
      }
    });

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, color: Color(0xFFE53935), size: 32),
          onPressed: () => Navigator.of(context).pop(), 
        ),
        actions: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFFE53935),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.question_mark, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          const LanguageSelector(), 
          const SizedBox(width: 16),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Form(
            key: _formKey, 
            child: Column(
              children: [
                const SizedBox(height: 20),
                const _EmpeoLogoSmall(),
                const SizedBox(height: 40),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress, 
                  decoration: InputDecoration(hintText: s.email),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return s.emailError;
                    if (!v.contains('@')) return s.emailInvalid; 
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword, 
                  decoration: InputDecoration(
                    hintText: s.password,
                    suffixIcon: IconButton(
                      icon: Icon(_obscurePassword ? Icons.visibility_off : Icons.visibility),
                      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  validator: (v) {
                    if (v == null || v.isEmpty) return s.pwdError;
                    return null;
                  },
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(s.forgotPwd),
                  ),
                ),
                if (authState.error != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      authState.error!, 
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: authState.isLoading ? null : _onSignIn,
                    child: authState.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ) 
                        : Text(s.signIn),
                  ),
                ),
                const SizedBox(height: 24),
                _OrDivider(label: s.orWith),
                const SizedBox(height: 16),
                const _SocialLoginRow(),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {},
                  child: Text(s.emailSignIn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Shared UI Widgets ────────────────────────────────────────────────────────
class _EmpeoLogoSmall extends StatelessWidget {
  const _EmpeoLogoSmall();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.people, color: Colors.orange.shade700, size: 32),
        const SizedBox(width: 8),
        Text(
          'empeo',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: Colors.orange.shade700,
                fontWeight: FontWeight.bold,
              ),
        ),
      ],
    );
  }
}

class _OrDivider extends StatelessWidget {
  final String label;
  const _OrDivider({required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()), 
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
        ),
        const Expanded(child: Divider()), 
      ],
    );
  }
}

class _SocialLoginRow extends StatelessWidget {
  const _SocialLoginRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _SocialBtn(icon: Icons.g_mobiledata, onTap: () {}),
        const SizedBox(width: 12),
        _SocialBtn(icon: Icons.window, onTap: () {}),
        const SizedBox(width: 12),
        _SocialBtn(icon: Icons.facebook, onTap: () {}),
        const SizedBox(width: 12),
        _SocialBtn(icon: Icons.chat_bubble, onTap: () {}),
      ],
    );
  }
}

class _SocialBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _SocialBtn({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8), 
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 24),
      ),
    );
  }
}