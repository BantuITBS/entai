import '../../pages/auth/LoginScreen.dart';
import '../../components/legacy/buttons/CustomButton.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<Map<String, dynamic>> aiTools = [
    {
      'title': 'Text Generation',
      'description':
          'Generate high-quality content, emails, articles, and code using enterprise-grade LLMs.',
      'icon': Icons.text_fields,
      'id': 'text-gen',
    },
    {
      'title': 'Image Generation',
      'description':
          'Create stunning visuals from simple prompts with modern diffusion models.',
      'icon': Icons.image_outlined,
      'id': 'image-gen',
    },
    {
      'title': 'Data Analytics',
      'description':
          'Unlock insights with AI-powered analytics, predictions, and visualizations.',
      'icon': Icons.bar_chart_rounded,
      'id': 'analytics',
    },
    {
      'title': 'Workflow Automation',
      'description':
          'Automate workflows and integrate AI into your business processes.',
      'icon': Icons.auto_fix_high,
      'id': 'automation',
    },
    {
      'title': 'Document Processing',
      'description':
          'Extract, summarize, and analyze PDFs, contracts, and reports.',
      'icon': Icons.description_outlined,
      'id': 'doc-process',
    },
    {
      'title': 'Code Assistant',
      'description':
          'Accelerate development with AI-powered code generation and review.',
      'icon': Icons.code,
      'id': 'code-assist',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    const accentColor = Color(0xFF6C63FF); // Elementor-style purple/blue

    return Scaffold(
      backgroundColor: const Color(0xFF0F1115),
      body: CustomScrollView(
        slivers: [
          /// ================= HERO HEADER =================
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF1A1D29),
                      Color(0xFF0F1115),
                    ],
                  ),
                ),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 48),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Enterprise AI Platform',
                          style: theme.textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          width: 600,
                          child: Text(
                            'All your AI capabilities — text, images, analytics, and automation — unified in one powerful platform.',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.white70,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// ================= SECTION HEADER =================
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 48, 32, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Capabilities',
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose a tool to get started',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white60,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// ================= TOOL GRID =================
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 420,
                mainAxisSpacing: 32,
                crossAxisSpacing: 32,
                childAspectRatio: 1.15,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final tool = aiTools[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => context.go('/ai-tools/${tool['id']}'),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF1C2030),
                            Color(0xFF141826),
                          ],
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.06),
                        ),
                      ),
                      padding: const EdgeInsets.all(28),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 56,
                            width: 56,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: accentColor.withOpacity(0.15),
                            ),
                            child: Icon(
                              tool['icon'],
                              color: accentColor,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            tool['title'],
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            tool['description'],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white70,
                              height: 1.5,
                            ),
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              Text(
                                'Launch tool',
                                style: theme.textTheme.labelLarge?.copyWith(
                                  color: accentColor,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(width: 8),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: accentColor,
                                size: 18,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
                childCount: aiTools.length,
              ),
            ),
          ),

          const SliverToBoxAdapter(
            child: SizedBox(height: 80),
          ),
        ],
      ),
    );
  }
}




