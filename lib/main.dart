
import 'package:flutter/material.dart';
import 'package:truthlensfrontend/screens/dashboard_screen.dart';
import 'package:truthlensfrontend/screens/link_input_screen.dart';
import 'package:truthlensfrontend/screens/login_screen.dart';
import 'package:truthlensfrontend/screens/signup_screen.dart';
import 'package:truthlensfrontend/screens/upload_screen.dart';
import 'package:truthlensfrontend/utils/app_theme.dart';

void main() {
  runApp(const TruthLensApp());
}

class TruthLensApp extends StatelessWidget {
  const TruthLensApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TruthLens',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/login', // Start with login
      routes: {
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/upload': (context) => const UploadScreen(),
        '/link-input': (context) => const LinkInputScreen(),
      },
    );
  }
}
