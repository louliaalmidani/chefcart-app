import 'package:flutter/material.dart';
import 'package:untitled10/features/Auth/presentation/pages/login/widgets/login_body.dart';
class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFffff99), // Light yellow background
      body: LoginBody(),
    );
  }
}
