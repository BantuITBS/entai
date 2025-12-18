import '../../pages/auth/LoginScreen.dart';
import '../../components/legacy/buttons/CustomButton.dart';
import 'package:flutter/material.dart';

class AdminPanelScreen extends StatelessWidget {
  const AdminPanelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Admin Panel',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}




