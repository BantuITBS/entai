// lib/ui/pages/home/home_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Enterprise AI Tools
  final List<Map<String, dynamic>> aiTools = const [
    {
      'title': 'Text Generation',
      'description': 'Generate high-quality content, reports, emails, and code using advanced LLMs.',
      'icon': Icons.auto_fix_high_outlined,
    },
    {
      'title': 'Image Generation',
      'description': 'Create professional visuals and designs from natural language prompts.',
      'icon': Icons.image_outlined,
    },
    {
      'title': 'Data Analytics',
      'description': 'Transform raw data into actionable insights with AI-powered visualization.',
      'icon': Icons.bar_chart_outlined,
    },
    {
      'title': 'Document Intelligence',
      'description': 'Extract, summarize, and analyze information from PDFs and contracts.',
      'icon': Icons.description_outlined,
    },
    {
      'title': 'Workflow Automation',
      'description': 'Automate repetitive business processes with intelligent agents.',
      'icon': Icons.smart_toy_outlined,
    },
    {
      'title': 'Code Assistant',
      'description': 'Accelerate development with AI-powered code generation and review.',
      'icon': Icons.code_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isLargeScreen = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ===== HERO SECTION =====
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 120,
                horizontal: isLargeScreen ? 80 : 32,
              ),
              child: Column(
                children: [
                  Text(
                    'Enterprise AI Platform',
                    style: textTheme.displayLarge?.copyWith(
                      fontSize: isLargeScreen ? 64 : 48,
                      fontWeight: FontWeight.bold,
                      height: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'One unified environment for all your organization\'s AI capabilities',
                    style: textTheme.headlineMedium?.copyWith(
                      fontSize: isLargeScreen ? 28 : 24,
                      color: colorScheme.onBackground.withOpacity(0.8),
                      fontWeight: FontWeight.w400,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 48),
                  Wrap(
                    spacing: 20,
                    runSpacing: 16,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          context.go('/dashboard'); // Navigate to the main app dashboard
                        },
                        style: theme.elevatedButtonTheme.style,
                        child: const Text('Explore Tools'),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          // Optional: Navigate to contact/demo page later
                          // context.go('/contact');
                        },
                        style: theme.outlinedButtonTheme.style,
                        child: const Text('Request Demo'),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ===== AI TOOLS GRID SECTION =====
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 100,
                horizontal: isLargeScreen ? 80 : 32,
              ),
              color: colorScheme.surface,
              child: Column(
                children: [
                  Text(
                    'Powerful AI Tools in One Platform',
                    style: textTheme.displayMedium?.copyWith(
                      fontSize: isLargeScreen ? 44 : 36,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Everything your team needs to innovate faster',
                    style: textTheme.titleMedium?.copyWith(
                      fontSize: 20,
                      color: colorScheme.onSurface.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 32,
                    runSpacing: 32,
                    children: aiTools.map((tool) {
                      return ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 340),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                            side: BorderSide(
                              color: theme.brightness == Brightness.dark
                                  ? colorScheme.surface.withOpacity(0.5)
                                  : colorScheme.primary.withOpacity(0.15),
                              width: 1.5,
                            ),
                          ),
                          color: colorScheme.surface,
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    color: colorScheme.primary.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Icon(
                                    tool['icon'] as IconData,
                                    size: 40,
                                    color: colorScheme.primary,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  tool['title'] as String,
                                  style: textTheme.titleLarge?.copyWith(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: colorScheme.onSurface,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  tool['description'] as String,
                                  style: textTheme.bodyMedium?.copyWith(
                                    fontSize: 16,
                                    color: colorScheme.onSurface.withOpacity(0.8),
                                    height: 1.6,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            // ===== FINAL CTA SECTION =====
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 100,
                horizontal: isLargeScreen ? 80 : 32,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withOpacity(0.8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Ready to Transform Your Workflow?',
                    style: textTheme.displayMedium?.copyWith(
                      fontSize: isLargeScreen ? 44 : 36,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Deploy enterprise-grade AI securely across your organization',
                    style: textTheme.titleLarge?.copyWith(
                      fontSize: 20,
                      color: Colors.white.withOpacity(0.9),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () {
                      context.go('/dashboard'); // Navigate to dashboard
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: colorScheme.primary,
                      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 20),
                      elevation: 8,
                      shadowColor: Colors.black.withOpacity(0.25),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      'Get Started Today',
                      style: textTheme.titleMedium?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}