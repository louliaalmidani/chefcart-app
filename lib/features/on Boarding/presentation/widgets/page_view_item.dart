import 'package:flutter/material.dart';
import 'package:untitled10/core/constants.dart';
import 'package:untitled10/core/utils/size_config.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({super.key, this.image, this.title, this.subTitle});

  final String? image;
  final String? title;
  final String? subTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: SizeConfig.defaultSize! * 15,
        ),
        SizedBox(
            height: SizeConfig.defaultSize! * 40,
            child: Image.asset(image!)),
        SizedBox(height: 10),
        Text(
          title!,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20 ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 7),
        Text(
          subTitle!,
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15 , color: SecondaryColor),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
