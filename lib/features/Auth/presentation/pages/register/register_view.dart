import 'package:flutter/material.dart';
import 'package:untitled10/features/Auth/presentation/pages/register/widgets/register_body.dart';
class RegisterView extends StatelessWidget {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: const Color(0xFFffff99), // Light yellow background
      body: RegisterBody(),
    );
  }
}
