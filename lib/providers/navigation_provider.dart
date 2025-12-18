// lib/providers/navigation_provider.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A centralised navigation provider for key sections of the app.
/// This keeps navigation logic separate from UI code and makes it reusable
/// across header buttons, drawer items, and other places.
class NavigationProvider {
  const NavigationProvider._();

  /// Navigate to the EntAI Labs consultation page
  static void goToEntAiLabs(BuildContext context) {
    context.go('/entailabs');
  }

  /// Navigate to the Fast Inference page
  static void goToFastInference(BuildContext context) {
    context.go('/fastinference');
  }

  /// Navigate to the Shop page
  static void goToShop(BuildContext context) {
    context.go('/shop');
  }
}