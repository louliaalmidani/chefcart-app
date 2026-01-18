import 'package:flutter/material.dart';
import 'package:untitled10/core/constants.dart';
import 'package:untitled10/core/utils/size_config.dart';

class CustomGeneralButton extends StatelessWidget {
  const CustomGeneralButton({super.key, this.text, this.onTap});
   final String? text;
   final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context); // ✅ You must call this every time in every screen
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 60,
        width: SizeConfig.screenWidth,
        decoration: BoxDecoration(
          color: PrimaryColor,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(text! , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}
