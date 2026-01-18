import 'package:flutter/material.dart';
import 'package:untitled10/features/Auth/presentation/pages/complete_information/widgets/complete_Information_body.dart';
class CompleteInformationView extends StatelessWidget {
  const CompleteInformationView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body:CompleteInformationBody(),
    );
  }
}
