\lib = 'lib'

Write-Host 'Fixing Dart imports...'

Get-ChildItem -Path \lib -Recurse -Filter *.dart | ForEach-Object {
    \C:\Users\takawira\enterprise_ai_platform\lib\ui\pages\legacy\login_screen.dart = \.FullName
    \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
 = Get-Content \C:\Users\takawira\enterprise_ai_platform\lib\ui\pages\legacy\login_screen.dart -Raw
    \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
 = \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}


    \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
 = \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
 
        -replace 'package:enterprise_ai_platform/themes/', 'package:enterprise_ai_platform/theme/' 
        -replace 'package:enterprise_ai_platform/screens/', 'package:enterprise_ai_platform/ui/pages/legacy/' 
        -replace 'package:enterprise_ai_platform/widgets/', 'package:enterprise_ai_platform/ui/components/legacy/'

    if (\import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
 -ne \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}
) {
        Set-Content -Path \C:\Users\takawira\enterprise_ai_platform\lib\ui\pages\legacy\login_screen.dart -Value \import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Login Screen',
          style: Theme.of(context).textTheme.displayMedium,
        ),
      ),
    );
  }
}

        Write-Host "Updated imports in \C:\Users\takawira\enterprise_ai_platform\lib\ui\pages\legacy\login_screen.dart"
    }
}

Write-Host 'Import refactor complete.'
