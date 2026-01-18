import 'package:flutter/material.dart';
import 'package:untitled10/features/on%20Boarding/presentation/widgets/page_view_item.dart';

class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key,@required this.pageController});
  final PageController? pageController;
  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      children: [
        PageViewItem(
          image: 'assets/images/onboarding_one.png',
          title: 'Shop Smart, Shop Easy',
          subTitle:
              'Discover everything you need at your fingertips — fast, simple, and all in one place.',
        ),
        PageViewItem(
          image: 'assets/images/onboarding_two.png',
          title: 'All Your Favorites in One Place',
          subTitle:
              'Your must-haves — everything you love, right where you need it.',
        ),
        PageViewItem(
          image: 'assets/images/onboarding_three.png',
          title: 'Fast & Reliable Delivery',
          subTitle:
              'Your orders delivered to your door — on time, safely, and securely.',
        ),
      ],
    );
  }
}
