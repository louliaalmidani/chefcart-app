import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants.dart';
class CustomIndicator extends StatelessWidget {
  const CustomIndicator({super.key, required this.dotIndex});
  final double? dotIndex;
  @override
  Widget build(BuildContext context) {
    return DotsIndicator(
      decorator: DotsDecorator(
        size: const Size(10, 10),
        activeSize: const Size(13, 13),
        color: Colors.transparent,
        activeColor: Colors.yellow[600],
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
            side: BorderSide(color: Colors.yellow[600]!)
        ),
      ),
      dotsCount: 3 ,
      position: dotIndex!,
    );
  }
}
