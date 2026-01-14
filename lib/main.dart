import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fuel_control_app/core/theme/app_theme.dart';
import 'package:fuel_control_app/presentation/providers/card_provider.dart';
import 'package:fuel_control_app/presentation/screens/card/card_setup_screen.dart';
import 'package:fuel_control_app/presentation/screens/home/home_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: FuelControlApp(),
    ),
  );
}

class FuelControlApp extends StatelessWidget {
  const FuelControlApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fuel Control',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const InitialScreen(),
    );
  }
}

class InitialScreen extends ConsumerWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardAsync = ref.watch(activeCardProvider);

    return cardAsync.when(
      data: (card) {
        if (card == null) {
          return const CardSetupScreen();
        }
        return const HomeScreen();
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => Scaffold(
        body: Center(
          child: Text('Error: $error'),
        ),
      ),
    );
  }
}
