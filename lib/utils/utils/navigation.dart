// lib/utils/navigation.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../ui/pages/shop/shop_screen.dart';
import '../../ui/pages/fast_inference/fast_inference_screen.dart';
import '../../ui/pages/ent_ai_labs/ent_ai_labs_screen.dart';

enum AppSection {
  none,
  shop,
  fastInference,
  entAiLabs,
}

final appSectionProvider = StateProvider<AppSection>((ref) => AppSection.none);

class SectionContent extends ConsumerWidget {
  const SectionContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentSection = ref.watch(appSectionProvider);

    switch (currentSection) {
      case AppSection.shop:
        return const ShopScreen();
      case AppSection.fastInference:
        return const FastInferenceScreen();
      case AppSection.entAiLabs:
        return const EntAiLabsScreen(); // ← This must match the actual class name
      case AppSection.none:
      default:
        return const SizedBox.shrink();
    }
  }
}