// lib/main.dart

import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'ui/pages/home/home_screen.dart';
import 'ui/pages/ent_ai_labs/ent_ai_labs_screen.dart';
import 'ui/pages/fast_inference/fast_inference_screen.dart';
import 'ui/pages/shop/shop_screen.dart';
import 'theme/app_theme.dart';

// Import the global dark mode notifier from home_screen.dart
import 'ui/pages/home/home_screen.dart' show isDarkModeNotifier;

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),

    GoRoute(
      path: '/entailabs',
      name: 'entailabs',
      builder: (context, state) => const EntAiLabsScreen(),
    ),

    GoRoute(
      path: '/fastinference',
      name: 'fastinference',
      builder: (context, state) => const FastInferenceScreen(),
    ),

    GoRoute(
      path: '/shop',
      name: 'shop',
      builder: (context, state) => const ShopScreen(),
    ),

    // Optional: Keep a clean placeholder for future Software page
    GoRoute(
      path: '/software',
      name: 'software',
      builder: (context, state) => const Scaffold(
        backgroundColor: Colors.black87,
        body: Center(
          child: Text(
            'Software Suite\nComing Soon',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white70,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 80, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            'Page Not Found',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '${state.uri}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ],
      ),
    ),
  ),
);

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp.router(
          title: 'Entai - Enterprise AI Platform',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          routerConfig: router,
          debugShowCheckedModeBanner: false,

          // Smooth scrolling support for mouse, touch, etc.
          scrollBehavior: const MaterialScrollBehavior().copyWith(
            dragDevices: {
              PointerDeviceKind.touch,
              PointerDeviceKind.mouse,
              PointerDeviceKind.stylus,
              PointerDeviceKind.unknown,
            },
          ),

          // Prevent unwanted text scaling on different devices
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: const TextScaler.linear(1.0),
              ),
              child: child!,
            );
          },
        );
      },
    );
  }
}