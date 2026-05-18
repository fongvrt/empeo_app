import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:empeo_app/core/theme/app_theme.dart';
import 'package:empeo_app/core/theme/theme_provider.dart';
import 'package:empeo_app/features/auth/presentation/screens/invitation_screen.dart';
import 'package:empeo_app/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:empeo_app/features/auth/presentation/screens/pin_setup_screen.dart';
import 'package:empeo_app/core/navigation/home_shell.dart';

void main() {
  runApp(
    const ProviderScope(
      child: EmpeoApp(),
    ),
  );
}

class EmpeoApp extends ConsumerWidget {
  const EmpeoApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return MaterialApp(
      title: 'Empeo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: themeMode,
      initialRoute: '/',
      routes: {
        '/': (_) => const InvitationScreen(),
        '/sign-in': (_) => const SignInScreen(),
        '/pin-setup': (_) => const PinSetupScreen(),
        '/home': (_) => const HomeShell(),
      },
    );
  }
}