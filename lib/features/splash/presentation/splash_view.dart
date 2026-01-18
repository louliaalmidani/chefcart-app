import 'package:flutter/material.dart';
import 'package:untitled10/core/constants.dart';
import 'package:untitled10/features/splash/presentation/widgets/splash_body.dart';
class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PrimaryColor,
     body: SplashBody(),
    );
  }
}
