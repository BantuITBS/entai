import '../../pages/auth/LoginScreen.dart';
import '../../components/legacy/buttons/CustomButton.dart';
import 'package:flutter/material.dart';

class AIToolsScreen extends StatelessWidget {
  final String toolId;

  const AIToolsScreen({super.key, required this.toolId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'AI Tool: $toolId',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}




