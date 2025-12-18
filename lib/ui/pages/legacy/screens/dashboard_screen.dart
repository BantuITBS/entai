// lib/ui/pages/dashboard/dashboard_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  // Categorized real AI models based on the 6 tool categories (as of December 2025)
  final Map<String, List<Map<String, dynamic>>> categorizedModels = {
    'Text Generation': [
      {'name': 'Grok 4', 'provider': 'xAI', 'description': 'Advanced reasoning and multimodal capabilities'},
      {'name': 'GPT-5', 'provider': 'OpenAI', 'description': 'Top performer in coding and complex tasks'},
      {'name': 'Claude 4 Opus', 'provider': 'Anthropic', 'description': 'Excellent for long-context and creative writing'},
      {'name': 'Gemini 2.5 Pro', 'provider': 'Google', 'description': 'Strong multimodal and reasoning'},
      {'name': 'Llama 4 Maverick', 'provider': 'Meta', 'description': 'Open-source with massive context window'},
    ],
    'Image Generation': [
      {'name': 'Nano Banana Pro', 'provider': 'Google', 'description': 'Best for photorealism and editing'},
      {'name': 'Imagen 4', 'provider': 'Google', 'description': 'High-quality realistic images'},
      {'name': 'Flux 1.1 Pro', 'provider': 'Black Forest Labs', 'description': 'Superior detail and prompt adherence'},
      {'name': 'Midjourney V7', 'provider': 'Midjourney', 'description': 'Artistic and creative styles'},
      {'name': 'DALL·E 5', 'provider': 'OpenAI', 'description': 'Integrated with ChatGPT, fast generation'},
    ],
    'Data Analytics': [
      {'name': 'ThoughtSpot AI', 'provider': 'ThoughtSpot', 'description': 'Natural language search and visualization'},
      {'name': 'Julius AI', 'provider': 'Julius', 'description': 'Data analysis and chart generation from prompts'},
      {'name': 'Tableau GPT', 'provider': 'Tableau', 'description': 'AI-powered insights and dashboards'},
      {'name': 'Power BI Copilot', 'provider': 'Microsoft', 'description': 'Automated reports and predictive analytics'},
      {'name': 'Polymer AI', 'provider': 'Polymer', 'description': 'Pattern detection and no-code dashboards'},
    ],
    'Document Intelligence': [
      {'name': 'Azure Document Intelligence', 'provider': 'Microsoft', 'description': 'Advanced OCR and structured extraction'},
      {'name': 'Google Document AI', 'provider': 'Google', 'description': 'Layout analysis and entity extraction'},
      {'name': 'AWS Textract', 'provider': 'Amazon', 'description': 'Handwriting and form processing'},
      {'name': 'DeepSeek-OCR', 'provider': 'DeepSeek', 'description': 'Efficient for long documents'},
      {'name': 'ABBYY Vantage', 'provider': 'ABBYY', 'description': 'Enterprise IDP with skills marketplace'},
    ],
    'Workflow Automation': [
      {'name': 'Diaflow Agents', 'provider': 'Diaflow', 'description': 'No-code AI agent builder'},
      {'name': 'Gumloop', 'provider': 'Gumloop', 'description': 'Visual workflow automation with AI'},
      {'name': 'n8n AI Nodes', 'provider': 'n8n', 'description': 'Open-source workflow with AI integrations'},
      {'name': 'Activepieces AI', 'provider': 'Activepieces', 'description': 'Self-hosted automation agents'},
      {'name': 'Relay.app', 'provider': 'Relay', 'description': 'Human-in-the-loop AI workflows'},
    ],
    'Code Assistant': [
      {'name': 'GitHub Copilot', 'provider': 'GitHub/OpenAI', 'description': 'Most widely used IDE integration'},
      {'name': 'Windsurf (Devin)', 'provider': 'Cognition', 'description': 'Agentic coding with autonomous tasks'},
      {'name': 'Cursor', 'provider': 'Cursor', 'description': 'AI-native IDE with full project editing'},
      {'name': 'Tabnine', 'provider': 'Tabnine', 'description': 'Privacy-focused with local models'},
      {'name': 'Qodo', 'provider': 'Qodo', 'description': 'Enterprise code review and testing'},
    ],
  };

  String? selectedCategory;
  String? selectedModel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLargeScreen = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        elevation: 0,
        title: Row(
          children: [
            // Left-aligned navigation links
            ...['HOME', 'SOFTWARE', 'ENTAI LABS', 'FAST INFERENCE', 'SHOP', 'CONTACT', 'LOGIN'].map(
              (item) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12.0),
                child: TextButton(
                  onPressed: () {
                    if (item == 'HOME') context.go('/');
                    if (item == 'LOGIN') context.go('/login');
                  },
                  child: Text(
                    item,
                    style: TextStyle(
                      color: theme.textTheme.bodyLarge?.color,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        actions: [
          // Hamburger menu on the far right
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              _scaffoldKey.currentState?.openEndDrawer();
            },
            tooltip: 'Menu',
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: isLargeScreen ? null : _buildDrawer(theme),
      endDrawer: isLargeScreen ? null : _buildDrawer(theme),
      body: Row(
        children: [
          // Permanent Left Sidebar (categories)
          if (isLargeScreen)
            Container(
              width: 280,
              color: theme.colorScheme.surface,
              child: _buildCategorySidebar(theme, isPermanent: true),
            ),

          // Main Content Area
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: _buildMainContent(theme),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySidebar(ThemeData theme, {required bool isPermanent}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
          child: Text(
            'AI Tool Categories',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            children: categorizedModels.keys.map((category) {
              final isSelected = selectedCategory == category;
              return ListTile(
                leading: Icon(Icons.category, color: theme.colorScheme.primary),
                title: Text(
                  category,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    color: isSelected ? theme.colorScheme.primary : null,
                  ),
                ),
                selected: isSelected,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                onTap: () {
                  setState(() {
                    selectedCategory = category;
                    selectedModel = null; // Reset model selection
                  });
                  if (!isPermanent) {
                    _scaffoldKey.currentState?.closeEndDrawer();
                  }
                },
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildMainContent(ThemeData theme) {
    if (selectedCategory == null) {
      return Align(
        alignment: Alignment.topLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select a category from the sidebar',
              style: theme.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              'Choose a tool category to view available state-of-the-art AI models.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurface.withOpacity(0.7),
              ),
            ),
          ],
        ),
      );
    }

    if (selectedModel == null) {
      final models = categorizedModels[selectedCategory]!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedCategory!,
            style: theme.textTheme.displayLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          Text(
            'Select a model to start prompting',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 32),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 400,
                childAspectRatio: 3 / 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: models.length,
              itemBuilder: (context, index) {
                final model = models[index];
                return Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        selectedModel = model['name'] as String;
                      });
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            model['name'] as String,
                            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'by ${model['provider']}',
                            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.primary),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            model['description'] as String,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      );
    }

    // Selected model → Show prompting area
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () {
                setState(() {
                  selectedModel = null;
                });
              },
            ),
            Text(
              'Prompting $selectedModel',
              style: theme.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        const SizedBox(height: 32),
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.dividerColor),
            ),
            child: Column(
              children: [
                const Expanded(
                  child: Center(
                    child: Text(
                      'Chat history will appear here...\n(This is a placeholder - integrate real API calls for the selected model)',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ),
                const Divider(),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Enter your prompt here...',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        maxLines: 3,
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton(
                      onPressed: () {
                        // TODO: Send prompt to selected model API
                      },
                      child: const Text('Send'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDrawer(ThemeData theme) {
    return Drawer(
      child: _buildCategorySidebar(theme, isPermanent: false),
    );
  }
}