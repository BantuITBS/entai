// lib/routes/app_router.dart

import 'package:enterprise_ai_platform/ui/pages/ent_ai_labs/ent_ai_labs_screen.dart';
import 'package:enterprise_ai_platform/ui/pages/fast_inference/fast_inference_screen.dart';
import 'package:enterprise_ai_platform/ui/pages/shop/shop_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/dashboard',
  routes: [
    // Your existing routes here (dashboard, login, etc.)

    // Replace or remove the placeholder /software route
    // Remove this block entirely if you don't have a Software screen yet:
    // GoRoute(
    //   path: '/software',
    //   builder: (context, state) => const Scaffold(... 'Software Page - Coming Soon' ...),
    // ),

    GoRoute(
      path: '/entailabs',
      builder: (context, state) => const EntAiLabsScreen(),
    ),

    GoRoute(
      path: '/fastinference',
      builder: (context, state) => const FastInferenceScreen(),
    ),

    GoRoute(
      path: '/shop',
      builder: (context, state) => const ShopScreen(),
    ),
  ],
);