import 'package:flutter/material.dart';
import 'dart:async';
import 'package:get/get.dart';
import 'package:island_pass/Screens/Onboarding/on_boardingscreen.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';
import 'package:island_pass/custom_widgets/app_images.dart';



class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Get.to(OnboardingScreen(),transition: Transition.noTransition,duration: Duration.zero);
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.blue,
      body: Center(
        child: Image.asset(
          AppImages.logo,
          width: width * 0.8,
          height: height * 0.5,
        ),
      ),
    );
  }
}
