// lib/ui/pages/home/home_screen.dart
import 'dart:io';
import 'dart:math';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:enterprise_ai_platform/theme/app_theme.dart';
import 'package:enterprise_ai_platform/providers/navigation_provider.dart';
import 'package:url_launcher/url_launcher.dart';

final ValueNotifier<bool> isDarkModeNotifier = ValueNotifier<bool>(true);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  late AnimationController _hamburgerController;
  bool _isHamburgerActive = false;
  bool _showAssistant = false;

  final Map<String, List<Map<String, dynamic>>> categorizedModels = {
    'Text Generation': [
      {'name': 'GPT-OSS 20B', 'speed': '1000 tok/s', 'context': '128k', 'input': 'R 3.70', 'output': 'R 18.50', 'new': true, 'icon': Icons.auto_awesome},
      {'name': 'GPT-OSS 120B', 'speed': '500 tok/s', 'context': '128k', 'input': 'R 5.55', 'output': 'R 27.75', 'active': true, 'icon': Icons.bolt},
      {'name': 'Kimi K2-0905 1T', 'speed': '200 tok/s', 'context': '256k', 'input': 'R 37.00', 'output': 'R 111.00', 'icon': Icons.star},
      {'name': 'Kimi K2 Thinking', 'speed': 'TBA', 'context': '256k+', 'input': 'Coming Soon', 'output': 'Coming Soon', 'comingSoon': true, 'icon': Icons.hourglass_empty},
      {'name': 'Llama 4 Scout', 'speed': '594 tok/s', 'context': '128k', 'input': 'R 4.07', 'output': 'R 12.58', 'icon': Icons.timeline},
      {'name': 'Llama 4 Maverick', 'speed': '562 tok/s', 'context': '128k', 'input': 'R 7.40', 'output': 'R 22.20', 'icon': Icons.flash_on},
      {'name': 'Qwen-3 32B', 'speed': '662 tok/s', 'context': '131k', 'input': 'R 10.73', 'output': 'R 21.83', 'icon': Icons.speed},
      {'name': 'Llama 3.3 70B Versatile', 'speed': '394 tok/s', 'context': '128k', 'input': 'R 21.83', 'output': 'R 29.23', 'icon': Icons.auto_awesome_mosaic},
      {'name': 'Llama 3.1 8B Instant', 'speed': '840 tok/s', 'context': '128k', 'input': 'R 1.85', 'output': 'R 2.96', 'icon': Icons.rocket_launch},
    ],
    'Image Generation': [
      {'name': 'Flux 1.1 Pro', 'provider': 'Black Forest Labs', 'speed': 'High', 'note': 'Best detail & prompt adherence', 'icon': Icons.palette},
      {'name': 'Imagen 4', 'provider': 'Google', 'speed': 'Fast', 'note': 'High-quality realistic images', 'icon': Icons.photo_camera},
      {'name': 'Midjourney V7', 'provider': 'Midjourney', 'speed': 'Artistic', 'note': 'Creative & stylistic excellence', 'icon': Icons.brush},
      {'name': 'DALL·E 5', 'provider': 'OpenAI', 'speed': 'Fast', 'note': 'Integrated with ChatGPT', 'icon': Icons.color_lens},
      {'name': 'Nano Banana Pro', 'provider': 'Google', 'speed': 'Ultra-fast', 'note': 'Photorealism & editing', 'icon': Icons.hdr_strong},
    ],
    'Data Analytics': [
      {'name': 'ThoughtSpot AI', 'provider': 'ThoughtSpot', 'note': 'Natural language search & visualization', 'icon': Icons.analytics},
      {'name': 'Julius AI', 'provider': 'Julius', 'note': 'Data analysis & chart generation from prompts', 'icon': Icons.insert_chart},
      {'name': 'Tableau GPT', 'provider': 'Tableau', 'note': 'AI-powered insights & dashboards', 'icon': Icons.dashboard},
      {'name': 'Power BI Copilot', 'provider': 'Microsoft', 'note': 'Automated reports & predictive analytics', 'icon': Icons.timeline},
      {'name': 'Polymer AI', 'provider': 'Polymer', 'note': 'Pattern detection & no-code dashboards', 'icon': Icons.polyline},
    ],
    'Document Intelligence': [
      {'name': 'Azure Document Intelligence', 'provider': 'Microsoft', 'note': 'Advanced OCR & structured extraction', 'icon': Icons.description},
      {'name': 'Google Document AI', 'provider': 'Google', 'note': 'Layout analysis & entity extraction', 'icon': Icons.document_scanner},
      {'name': 'AWS Textract', 'provider': 'Amazon', 'note': 'Handwriting & form processing', 'icon': Icons.text_fields},
      {'name': 'DeepSeek-OCR', 'provider': 'DeepSeek', 'note': 'Efficient for long documents', 'icon': Icons.search},
      {'name': 'ABBYY Vantage', 'provider': 'ABBYY', 'note': 'Enterprise IDP with skills marketplace', 'icon': Icons.work},
      {'name': 'Whisper V3 Large', 'speed': '217x', 'context': 'ASR', 'input': 'R 4.11', 'output': 'Audio transcription', 'icon': Icons.mic},
      {'name': 'Whisper Large v3 Turbo', 'speed': '228x', 'context': 'ASR', 'input': 'R 1.48', 'output': 'Audio transcription', 'icon': Icons.record_voice_over},
      {'name': 'Llama Guard 4 12B', 'speed': '325 tok/s', 'context': '128k', 'input': 'R 7.40', 'output': 'R 7.40', 'icon': Icons.security},
    ],
    'Workflow Automation': [
      {'name': 'Basic Search Tool', 'speed': 'API', 'context': 'Tool', 'input': 'R 185', 'output': 'Per 1000 requests', 'icon': Icons.search},
      {'name': 'Advanced Search Tool', 'speed': 'API', 'context': 'Tool', 'input': 'R 296', 'output': 'Per 1000 requests', 'icon': Icons.find_in_page},
      {'name': 'Code Execution Tool', 'speed': 'Runtime', 'context': 'Tool', 'input': 'R 6.66', 'output': 'Per hour', 'icon': Icons.code},
      {'name': 'Browser Automation Tool', 'speed': 'Runtime', 'context': 'Tool', 'input': 'R 2.96', 'output': 'Per hour', 'icon': Icons.web},
      {'name': 'Diaflow Agents', 'provider': 'Diaflow', 'note': 'No-code AI agent builder', 'icon': Icons.engineering},
      {'name': 'Gumloop', 'provider': 'Gumloop', 'note': 'Visual workflow automation with AI', 'icon': Icons.loop},
      {'name': 'n8n AI Nodes', 'provider': 'n8n', 'note': 'Open-source workflow with AI integrations', 'icon': Icons.share},
      {'name': 'Activepieces AI', 'provider': 'Activepieces', 'note': 'Self-hosted automation agents', 'icon': Icons.precision_manufacturing},
      {'name': 'Relay.app', 'provider': 'Relay', 'note': 'Human-in-the-loop AI workflows', 'icon': Icons.handshake},
    ],
    'Code Assistant': [
      {'name': 'GitHub Copilot', 'provider': 'GitHub/OpenAI', 'note': 'Most widely used IDE integration', 'icon': Icons.terminal},
      {'name': 'Windsurf (Devin)', 'provider': 'Cognition', 'note': 'Agentic coding with autonomous tasks', 'icon': Icons.sailing},
      {'name': 'Cursor', 'provider': 'Cursor', 'note': 'AI-native IDE with full project editing', 'icon': Icons.edit},
      {'name': 'Tabnine', 'provider': 'Tabnine', 'note': 'Privacy-focused with local models', 'icon': Icons.privacy_tip},
      {'name': 'Qodo', 'provider': 'Qodo', 'note': 'Enterprise code review and testing', 'icon': Icons.verified_user},
    ],
  };

  final List<String> categories = [
    'Text Generation',
    'Image Generation',
    'Data Analytics',
    'Document Intelligence',
    'Workflow Automation',
    'Code Assistant',
  ];

  final Map<String, IconData> categoryIcons = {
    'Text Generation': Icons.chat_bubble_outline,
    'Image Generation': Icons.image,
    'Data Analytics': Icons.analytics_outlined,
    'Document Intelligence': Icons.description,
    'Workflow Automation': Icons.settings_input_composite,
    'Code Assistant': Icons.code,
  };

  String? selectedCategory;
  String? selectedModel;

  final TextEditingController _promptController = TextEditingController();
  final List<Map<String, String>> _chatHistory = [];

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _employeeCountController = TextEditingController();

  File? _attachedFile;
  String? _attachedFileName;
  bool _isCompanySignUp = false;

  @override
  void initState() {
    super.initState();
    _hamburgerController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _hamburgerController.dispose();
    _promptController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _companyNameController.dispose();
    _employeeCountController.dispose();
    super.dispose();
  }

  void _toggleHamburger() {
    setState(() {
      _isHamburgerActive = !_isHamburgerActive;
      if (_isHamburgerActive) {
        _hamburgerController.forward();
        _scaffoldKey.currentState?.openDrawer();
      } else {
        _hamburgerController.reverse();
        _scaffoldKey.currentState?.closeDrawer();
      }
    });
  }

  Future<void> _pickAttachment() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      setState(() {
        _attachedFile = File(result.files.single.path!);
        _attachedFileName = result.files.single.name;
      });
    }
  }

  void _clearAttachment() {
    setState(() {
      _attachedFile = null;
      _attachedFileName = null;
    });
  }

  void _sendPrompt() {
    if (_promptController.text.trim().isEmpty && _attachedFile == null) return;
    setState(() {
      String userMessage = _promptController.text.trim();
      if (_attachedFileName != null) {
        userMessage += ' [Attached: $_attachedFileName]';
      }
      _chatHistory.add({'role': 'user', 'content': userMessage});
      _chatHistory.add({'role': 'assistant', 'content': 'This is a simulated response from $selectedModel.'});
      _promptController.clear();
      _clearAttachment();
    });
  }

  void _interrupt() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Generation interrupted')));
  }

  void _clearChat() {
    setState(() {
      _chatHistory.clear();
    });
  }

  void _report() {
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Message reported')));
  }

  void _showSignUpModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Container(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.9,
              ),
              margin: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.scaffoldBackgroundColor,
                borderRadius: BorderRadius.circular(28),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 40, offset: Offset(0, 20)),
                ],
              ),
              child: Padding(
                padding: EdgeInsets.only(
                  left: 32,
                  right: 32,
                  top: 32,
                  bottom: MediaQuery.of(context).viewInsets.bottom + 32,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Sign Up',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              foreground: Paint()..shader = AppTheme.primaryGradient.createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(Icons.close, color: theme.textTheme.bodyMedium?.color),
                          ),
                        ],
                      ),
                      const SizedBox(height: 32),
                      SegmentedButton<bool>(
                        segments: const [
                          ButtonSegment(value: false, label: Text('Individual')),
                          ButtonSegment(value: true, label: Text('Company')),
                        ],
                        selected: {_isCompanySignUp},
                        onSelectionChanged: (Set<bool> newSelection) {
                          setModalState(() {
                            _isCompanySignUp = newSelection.first;
                          });
                        },
                      ),
                      const SizedBox(height: 32),
                      TextField(
                        controller: _emailController,
                        decoration: const InputDecoration(
                          labelText: 'Email',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Password',
                          prefixIcon: Icon(Icons.lock_outlined),
                        ),
                      ),
                      if (_isCompanySignUp) ...[
                        const SizedBox(height: 20),
                        TextField(
                          controller: _companyNameController,
                          decoration: const InputDecoration(
                            labelText: 'Company Name',
                            prefixIcon: Icon(Icons.business),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _employeeCountController,
                          decoration: const InputDecoration(
                            labelText: 'Number of Employees',
                            prefixIcon: Icon(Icons.people),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'We\'ll provide bulk licensing and centralized billing for your team.',
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.textTheme.bodyMedium?.color?.withOpacity(0.7)),
                        ),
                      ],
                      const SizedBox(height: 32),
                      SizedBox(
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.primaryColor,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(_isCompanySignUp ? 'Company sign-up request sent!' : 'Account created successfully!'),
                                backgroundColor: AppTheme.primaryColor,
                              ),
                            );
                          },
                          child: const Text(
                            'Create Account',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Center(
                        child: TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _showLoginModal();
                          },
                          child: const Text('Already have an account? Sign In'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showLoginModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 40, offset: Offset(0, 20)),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: 32,
              right: 32,
              top: 32,
              bottom: MediaQuery.of(context).viewInsets.bottom + 32,
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Sign In',
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          foreground: Paint()..shader = AppTheme.primaryGradient.createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.close, color: theme.textTheme.bodyMedium?.color),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock_outlined),
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Login successful!', style: TextStyle(fontWeight: FontWeight.w600)),
                            backgroundColor: AppTheme.primaryColor,
                          ),
                        );
                      },
                      child: const Text(
                        'Sign In',
                        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _showSignUpModal();
                      },
                      child: const Text('Don\'t have an account? Sign Up'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not launch $url')),
      );
    }
  }

  void _showContactModal(String type) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final theme = Theme.of(context);
        return Container(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.9,
          ),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(color: Colors.black26, blurRadius: 40, offset: Offset(0, 20)),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        type,
                        style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: Icon(Icons.close, color: theme.textTheme.bodyMedium?.color),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text('Offices', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _contactItem(Icons.location_on, 'South Africa (HQ)', 'The Pivot, 2nd Floor, 1 Montecasino Boulevard, Fourways, Sandton, Gauteng 2191'),
                  _contactItem(Icons.location_on, 'Zimbabwe', 'First Mutual Park, 100 Liberation Legacy Way, Borrowdale, Harare'),
                  _contactItem(Icons.location_on, 'Kenya', 'Floor 2, The Oval House, Ring Road, Parklands/Highbridge, Westlands, Nairobi'),
                  _contactItem(Icons.location_on, 'Zambia', 'Plot No. 12440, Leopards Hill Road, Lusaka'),
                  const SizedBox(height: 24),
                  Text('Emails', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _contactItem(Icons.email, 'General', 'info@entailabs.com', onTap: () => _launchURL('mailto:info@entailabs.com')),
                  _contactItem(Icons.email, 'Zimbabwe', 'zw@entailabs.com', onTap: () => _launchURL('mailto:zw@entailabs.com')),
                  _contactItem(Icons.email, 'Kenya', 'ke@entailabs.com', onTap: () => _launchURL('mailto:ke@entailabs.com')),
                  _contactItem(Icons.email, 'Zambia', 'zm@entailabs.com', onTap: () => _launchURL('mailto:zm@entailabs.com')),
                  const SizedBox(height: 24),
                  Text('Phones', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _contactItem(Icons.phone, 'South Africa', '+27 11 023 1995', onTap: () => _launchURL('tel:+27110231995')),
                  const SizedBox(height: 24),
                  Text('Links', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _contactItem(Icons.language, 'Website', 'https://entailabs.com', onTap: () => _launchURL('https://entailabs.com')),
                  _contactItem(Icons.event, 'Request Demo', 'https://entailabs.com/request-demo', onTap: () => _launchURL('https://entailabs.com/request-demo')),
                  _contactItem(Icons.support, 'Support Portal', 'https://support.entailabs.com', onTap: () => _launchURL('https://support.entailabs.com')),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _contactItem(IconData icon, String title, String value, {VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(
                    value,
                    style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8)),
                  ),
                ],
              ),
            ),
            if (onTap != null)
              Icon(Icons.open_in_new, size: 16, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Widget _buildAssistantModal() {
    return Positioned(
      bottom: 80,
      right: 20,
      child: Material(
        elevation: 20,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          width: 340,
          height: 420,
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 16,
                      child: Icon(Icons.smart_toy, color: AppTheme.primaryColor, size: 20),
                    ),
                    const SizedBox(width: 12),
                    Text('entai assistant', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 20),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                      onPressed: () => setState(() => _showAssistant = false),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _assistantBubble('Hello! I\'m entai assistant. How can I help you today?', false),
                    const SizedBox(height: 16),
                    _assistantBubble('Try asking: "What models do you have?"', true),
                    const SizedBox(height: 16),
                    _assistantBubble('Or: "Show me image generation models"', true),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Ask me anything...',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(icon: const Icon(Icons.send), onPressed: () {}),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _assistantBubble(String text, bool isExample) {
    return Align(
      alignment: isExample ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color: isExample ? AppTheme.primaryColor.withOpacity(0.1) : Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
        ),
        constraints: const BoxConstraints(maxWidth: 260),
        child: Text(text, style: const TextStyle(fontSize: 14)),
      ),
    );
  }

  Widget _buildHamburgerIcon(bool isDark) {
    return AnimatedBuilder(
      animation: _hamburgerController,
      builder: (context, child) {
        return Transform.rotate(
          angle: _hamburgerController.value * pi / 4,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _isHamburgerActive ? AppTheme.accentGradient.colors : AppTheme.primaryGradient.colors,
              ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: (_isHamburgerActive ? AppTheme.accentColor : AppTheme.primaryColor).withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 8,
                  child: Container(
                    width: 16,
                    height: 2,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  child: Container(
                    width: 16,
                    height: 2,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  bottom: 8,
                  child: Container(
                    width: 16,
                    height: 2,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildNavButton(String label, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            label.toLowerCase(),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).textTheme.bodyMedium?.color,
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactDropdown() {
    return PopupMenuButton<String>(
      icon: const Text('contact', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      offset: const Offset(0, 50),
      itemBuilder: (context) => [
        const PopupMenuItem(value: 'GENERAL INQUIRY', child: Text('general inquiry')),
        const PopupMenuItem(value: 'SALES INQUIRY', child: Text('sales inquiry')),
        const PopupMenuItem(value: 'SUPPORT', child: Text('support')),
      ],
      onSelected: _showContactModal,
    );
  }

  Widget _buildModernDrawer() {
    return Drawer(
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
              child: Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.rocket_launch, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'entai',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            foreground: Paint()..shader = AppTheme.primaryGradient.createShader(const Rect.fromLTWH(0, 0, 150, 30)),
                          ),
                        ),
                        Text(
                          'enterprise ai platform',
                          style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                      _toggleHamburger();
                    },
                    icon: Icon(Icons.close, color: Theme.of(context).textTheme.bodyMedium?.color),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  _buildDrawerItem(Icons.person_add, 'sign up', _showSignUpModal),
                  _buildDrawerItem(Icons.business, 'entai labs', () => NavigationProvider.goToEntAiLabs(context)),
                  _buildDrawerItem(Icons.bolt, 'fast inference', () => NavigationProvider.goToFastInference(context)),
                  _buildDrawerItem(Icons.shopping_bag, 'shop', () => NavigationProvider.goToShop(context)),
                  _buildDrawerItem(Icons.contact_support, 'contact', () {}),
                  const SizedBox(height: 32),
                  Text(
                    'AI Models & Tools',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6), letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 16),
                  ...categories.map((category) => _buildCategoryDrawerItem(category)).toList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String label, VoidCallback onTap) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: Theme.of(context).textTheme.bodyMedium?.color, size: 22),
              const SizedBox(width: 16),
              Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryDrawerItem(String category) {
    final isSelected = selectedCategory == category;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedCategory = category;
            if (categorizedModels[category]!.isNotEmpty) {
              selectedModel = categorizedModels[category]!.first['name'];
            }
          });
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppTheme.primaryColor.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
            border: isSelected ? Border.all(color: AppTheme.primaryColor.withOpacity(0.3)) : null,
          ),
          child: Row(
            children: [
              Icon(
                categoryIcons[category] ?? Icons.category,
                color: isSelected ? AppTheme.primaryColor : Theme.of(context).textTheme.bodyMedium?.color,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  category,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: isSelected ? AppTheme.primaryColor : Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: Theme.of(context).dividerColor.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                child: Text(
                  categorizedModels[category]!.length.toString(),
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool showSidebar = screenWidth >= 900;
    if (!showSidebar) return const SizedBox.shrink();

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 340),
      child: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 40, 24, 20),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.auto_awesome, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('AI Models & Tools', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Theme.of(context).textTheme.bodyLarge?.color)),
                        Text('Select a model to get started', style: TextStyle(fontSize: 12, color: Theme.of(context).textTheme.bodyMedium?.color)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: categories.map((category) {
                  final isExpanded = selectedCategory == category;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: isExpanded ? AppTheme.primaryColor.withOpacity(0.08) : Colors.transparent,
                      border: Border.all(color: AppTheme.primaryColor.withOpacity(isExpanded ? 0.3 : 0.15), width: 1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ExpansionTile(
                      leading: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: isExpanded ? AppTheme.primaryColor.withOpacity(0.1) : Theme.of(context).cardColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          categoryIcons[category] ?? Icons.category,
                          color: isExpanded ? AppTheme.primaryColor : Theme.of(context).textTheme.bodyMedium?.color,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        category,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isExpanded ? AppTheme.primaryColor : Theme.of(context).textTheme.bodyLarge?.color,
                        ),
                      ),
                      trailing: Text(
                        categorizedModels[category]!.length.toString(),
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color),
                      ),
                      initiallyExpanded: isExpanded,
                      children: categorizedModels[category]!.map((model) {
                        final isSelected = selectedModel == model['name'];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                          leading: Icon(model['icon'] as IconData?, size: 20, color: isSelected ? AppTheme.primaryColor : null),
                          title: Text(model['name']!, style: TextStyle(fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600)),
                          subtitle: model['note'] != null
                              ? Text(model['note']!)
                              : (model['speed'] != null
                                  ? Text('${model['speed']} • ${model['context']}')
                                  : null),
                          selected: isSelected,
                          selectedTileColor: AppTheme.primaryColor.withOpacity(0.1),
                          onTap: () {
                            setState(() {
                              selectedCategory = category;
                              selectedModel = model['name'];
                              _chatHistory.clear();
                            });
                          },
                        );
                      }).toList(),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlimFooter() {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool showSidebar = screenWidth >= 900;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          if (showSidebar) const SizedBox(width: 340),
          Expanded(
            child: Text(
              'Inference server developed by Entai Labs www.entailabs.com',
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.6),
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModelInfo(String label, String value, IconData icon) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppTheme.primaryColor),
        const SizedBox(width: 6),
        Text('$label: ', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Theme.of(context).textTheme.bodyMedium?.color)),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppTheme.primaryColor)),
      ],
    );
  }

  Widget _buildMessageBubble(String content, bool isUser, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser)
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
            ),
          if (!isUser) const SizedBox(width: 12),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
              decoration: BoxDecoration(
                color: isUser ? AppTheme.primaryColor.withOpacity(0.1) : (isDark ? AppTheme.surfaceDarkVariant : AppTheme.surfaceLightVariant),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(isUser ? 20 : 4),
                  topRight: Radius.circular(isUser ? 4 : 20),
                  bottomLeft: const Radius.circular(20),
                  bottomRight: const Radius.circular(20),
                ),
                border: Border.all(color: isUser ? AppTheme.primaryColor.withOpacity(0.2) : Theme.of(context).dividerColor),
              ),
              child: Text(content, style: TextStyle(fontSize: 15, color: Theme.of(context).textTheme.bodyLarge?.color, height: 1.5)),
            ),
          ),
          if (isUser) const SizedBox(width: 12),
          if (isUser)
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(color: isDark ? AppTheme.surfaceDarkVariant : AppTheme.surfaceLightVariant, borderRadius: BorderRadius.circular(10)),
              child: Icon(Icons.person, color: Theme.of(context).textTheme.bodyMedium?.color, size: 18),
            ),
        ],
      ),
    );
  }

  Widget _buildMainContent(bool isDark, double screenWidth) {
    final bool isMobile = screenWidth < 600;

    if (selectedModel == null) {
      final double imageSize = isMobile
          ? screenWidth * 0.85
          : (screenWidth > 1400 ? 680 : screenWidth * 0.45 + 30);

      return SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: isMobile ? 40 : 60, horizontal: isMobile ? 16 : 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: imageSize,
                    height: imageSize,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/cybog.jpeg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 20,
                    right: 20,
                    child: Column(
                      children: [
                        Text(
                          'Select an AI Model',
                          style: TextStyle(
                            fontSize: isMobile ? 28 : 36,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            shadows: const [Shadow(color: Colors.black54, blurRadius: 8, offset: Offset(0, 2))],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Pick from our curated AI models and tools to start your journey.',
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 20,
                            color: Colors.white,
                            height: 1.6,
                            fontWeight: FontWeight.w500,
                            shadows: const [Shadow(color: Colors.black54, blurRadius: 4, offset: Offset(0, 1))],
                          ),
                          textAlign: TextAlign.center,
                          softWrap: true,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: MediaQuery.of(context).padding.bottom + 80),
            ],
          ),
        ),
      );
    }

    final model = categorizedModels[selectedCategory]!.firstWhere((m) => m['name'] == selectedModel);

    return Column(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: 14),
          decoration: AppTheme.cardDecoration(isDark),
          child: Column(
            children: [
              Text(
                selectedModel!,
                style: TextStyle(
                  fontSize: isMobile ? 24 : 28,
                  fontWeight: FontWeight.w900,
                  color: isDark ? AppTheme.textPrimaryDark : AppTheme.textPrimaryLight,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: isMobile ? 40 : 50,
                    height: isMobile ? 40 : 50,
                    decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(16)),
                    child: Icon(model['icon'] ?? Icons.auto_awesome, color: Colors.white, size: isMobile ? 24 : 28),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Wrap(
                        spacing: 16,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          if (model['speed'] != null) _buildModelInfo('Speed', model['speed']!, Icons.speed),
                          if (model['context'] != null) _buildModelInfo('Context', model['context']!, Icons.memory),
                          if (model['input'] != null) _buildModelInfo('Input', model['input']!, Icons.arrow_downward),
                          if (model['output'] != null) _buildModelInfo('Output', model['output']!, Icons.arrow_upward),
                          if (model['provider'] != null) _buildModelInfo('Provider', model['provider']!, Icons.business),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => setState(() => selectedModel = null),
                  icon: Icon(Icons.close, color: Theme.of(context).textTheme.bodyMedium?.color),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: Column(
            children: [
              Expanded(
                child: _chatHistory.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Ready to Assist', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        reverse: true,
                        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: 16),
                        itemCount: _chatHistory.length,
                        itemBuilder: (context, index) {
                          final msg = _chatHistory[_chatHistory.length - 1 - index];
                          final isUser = msg['role'] == 'user';
                          return _buildMessageBubble(msg['content']!, isUser, isDark);
                        },
                      ),
              ),
              Container(
                margin: EdgeInsets.symmetric(horizontal: isMobile ? 12 : 16, vertical: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isDark ? AppTheme.surfaceDarkVariant : AppTheme.surfaceLightVariant,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: isDark ? AppTheme.borderDark : AppTheme.borderLight, width: 1),
                ),
                child: Column(
                  children: [
                    if (_attachedFileName != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: [
                            Icon(Icons.attach_file, color: AppTheme.primaryColor),
                            const SizedBox(width: 8),
                            Expanded(child: Text(_attachedFileName!, style: const TextStyle(fontSize: 14))),
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              onPressed: _clearAttachment,
                            ),
                          ],
                        ),
                      ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.attach_file),
                          onPressed: _pickAttachment,
                          tooltip: 'Attach file',
                        ),
                        Expanded(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxHeight: 200),
                            child: SingleChildScrollView(
                              physics: const AlwaysScrollableScrollPhysics(),
                              child: TextField(
                                controller: _promptController,
                                maxLines: null,
                                decoration: InputDecoration(
                                  hintText: 'Type your message...',
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                IconButton(icon: const Text('⏹', style: TextStyle(fontSize: 18)), onPressed: _interrupt, tooltip: 'Interrupt'),
                                IconButton(icon: const Text('🗑', style: TextStyle(fontSize: 18)), onPressed: _clearChat, tooltip: 'Clear'),
                                IconButton(icon: const Text('⚠️', style: TextStyle(fontSize: 18)), onPressed: _report, tooltip: 'Report'),
                              ],
                            ),
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(gradient: AppTheme.primaryGradient, shape: BoxShape.circle),
                              child: IconButton(
                                icon: const Icon(Icons.send, color: Colors.white),
                                onPressed: _sendPrompt,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool showSidebar = screenWidth >= 900;
    return ValueListenableBuilder<bool>(
      valueListenable: isDarkModeNotifier,
      builder: (context, isDark, _) {
        final theme = isDark ? AppTheme.darkTheme : AppTheme.lightTheme;
        return Theme(
          data: theme,
          child: Scaffold(
            key: _scaffoldKey,
            backgroundColor: theme.scaffoldBackgroundColor,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(100),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: theme.appBarTheme.backgroundColor ?? theme.scaffoldBackgroundColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth < 600 ? 16 : 24, vertical: 16),
                        child: Row(
                          children: [
                            MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: GestureDetector(
                                onTap: () => context.go('/'),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'entai',
                                      style: TextStyle(
                                        fontSize: screenWidth < 600 ? 22 : 28,
                                        fontWeight: FontWeight.w900,
                                        foreground: Paint()..shader = AppTheme.primaryGradient.createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                                      ),
                                    ),
                                    Text(
                                      'enterprise ai platform',
                                      style: TextStyle(fontSize: screenWidth < 600 ? 11 : 13, color: theme.textTheme.bodyMedium?.color),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Spacer(),
                            if (showSidebar) ...[
                              _buildNavButton('sign up', _showSignUpModal),
                              const SizedBox(width: 20),
                              _buildNavButton('entai labs', () => NavigationProvider.goToEntAiLabs(context)),
                              const SizedBox(width: 20),
                              _buildNavButton('fast inference', () => NavigationProvider.goToFastInference(context)),
                              const SizedBox(width: 20),
                              _buildNavButton('shop', () => NavigationProvider.goToShop(context)),
                              const SizedBox(width: 20),
                              _buildContactDropdown(),
                              const SizedBox(width: 30),
                            ],
                            IconButton(
                              onPressed: () => isDarkModeNotifier.value = !isDarkModeNotifier.value,
                              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                              tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                            const SizedBox(width: 12),
                            Container(
                              height: 48,
                              decoration: BoxDecoration(gradient: AppTheme.primaryGradient, borderRadius: BorderRadius.circular(16)),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(16),
                                  onTap: _showLoginModal,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 28),
                                    child: Row(
                                      children: [
                                        const Icon(Icons.person_outline, color: Colors.white, size: 20),
                                        const SizedBox(width: 8),
                                        const Text('login', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            if (!showSidebar)
                              GestureDetector(
                                onTap: _toggleHamburger,
                                child: _buildHamburgerIcon(isDark),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Divider(height: 1, thickness: 1, color: theme.dividerColor.withOpacity(0.3)),
                ],
              ),
            ),
            drawer: showSidebar ? null : _buildModernDrawer(),
            body: Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          if (showSidebar) _buildSidebar(),
                          Expanded(
                            child: _buildMainContent(isDark, screenWidth),
                          ),
                        ],
                      ),
                    ),
                    _buildSlimFooter(),
                  ],
                ),
                Positioned(
                  bottom: 20,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () => setState(() => _showAssistant = true),
                    backgroundColor: AppTheme.primaryColor,
                    elevation: 12,
                    child: const Icon(Icons.smart_toy, size: 32),
                  ),
                ),
                if (_showAssistant) _buildAssistantModal(),
              ],
            ),
          ),
        );
      },
    );
  }
}