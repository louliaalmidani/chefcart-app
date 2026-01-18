import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled10/core/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:untitled10/features/on%20Boarding/presentation/on_boarding_view.dart';
import 'dart:ui';
import 'dart:io';

class SplashBody extends StatefulWidget {
  const SplashBody({super.key});

  @override
  State<SplashBody> createState() => _SplashBodyState();
}

class _SplashBodyState extends State<SplashBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> cartSlideAnimation;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    cartSlideAnimation = Tween<Offset>(
      begin: Offset(0, 0),
      end: Offset(2, 0),
    ).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    Future.delayed(const Duration(milliseconds: 800), () {
      animationController.forward();
    });

    Future.delayed(const Duration(seconds: 3), () {
      Get.to(() => const OnBoardingView(), transition: Transition.fade);
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -80,
          left: -80,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: SecondaryColor!.withOpacity(0.05),
            ),
          ),
        ),

        // Main content
        Center(
          child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Market",
                  style: GoogleFonts.playfairDisplay(
                    textStyle: TextStyle(
                      fontSize: 58,
                      fontWeight: FontWeight.w700,
                      color: SecondaryColor,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10,
                          color: SecondaryColor!.withOpacity(0.3),
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  "Your smart market in a pocket",
                  style: GoogleFonts.roboto(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: SecondaryColor!.withOpacity(0.9),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // 🛒 Animated Cart Icon
                SlideTransition(
                  position: cartSlideAnimation,
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    size: 140,
                    color: SecondaryColor,
                  ),
                ),
              ],
            ),

        ),
      ],
    );
  }
}
