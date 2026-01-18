import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:get/get_navigation/get_navigation.dart';
import 'package:untitled10/core/constants.dart';
import 'package:untitled10/core/utils/size_config.dart';
import 'package:untitled10/core/widgets/custom_buttons.dart';
import 'package:untitled10/features/Auth/presentation/pages/login/login_view.dart';
import 'package:untitled10/features/on%20Boarding/presentation/widgets/custom_indicator.dart';
import 'package:untitled10/features/on%20Boarding/presentation/widgets/custom_page_view.dart';

class OnBoardingBody extends StatefulWidget {
  const OnBoardingBody({super.key});

  @override
  State<OnBoardingBody> createState() => _OnBoardingBodyState();
}

class _OnBoardingBodyState extends State<OnBoardingBody> {
  PageController? pageController;

  @override
  void initState() {
    pageController = PageController(
      initialPage: 0,
    )..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig()
        .init(context); // ✅ You must call this every time in every screen
    return Stack(
      children: [
        CustomPageView(
          pageController: pageController,
        ),
        Positioned(
          bottom: SizeConfig.defaultSize! * 18,
          left: 0,
          right: 0,
          child: CustomIndicator(
            dotIndex: pageController!.hasClients ? pageController?.page : 0,
          ),
        ),
        Visibility(
          visible: pageController!.hasClients
              ? (pageController?.page == 2 ? false : true)
              : true,
          child: Positioned(
              top: SizeConfig.defaultSize! * 10,
              right: 32,
              child:
              GestureDetector(
                onTap:() {
                  Get.to(() => const LoginView(), transition: Transition.rightToLeft , duration: Duration(milliseconds: 500));
                } ,
                child: Text(
                  "Skip",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              )),
        ),
        Positioned(
            left: SizeConfig.defaultSize! * 10,
            right: SizeConfig.defaultSize! * 10,
            bottom: SizeConfig.defaultSize! * 10,
            child: CustomGeneralButton(
              onTap: () {
                if (pageController!.page! < 2) {
                  pageController?.nextPage(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn);
                } else {
                  Get.to(() => const LoginView(), transition: Transition.rightToLeft , duration: Duration(milliseconds: 500));
                }
              },
              text: pageController!.hasClients
                  ? (pageController?.page == 2 ? "Get Started" : "Next")
                  : "Next",
            )),
      ],
    );
  }
}
