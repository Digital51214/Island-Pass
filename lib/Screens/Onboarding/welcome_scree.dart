import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:island_pass/Screens/Auth/auth_screen.dart';
import 'package:island_pass/custom_widgets/app_buttons.dart';
import 'package:island_pass/custom_widgets/app_textstyles.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    // Responsive font size calculations
    // Title ke liye width ka 7% aur description ke liye 4%
    final double titleSize = width * 0.07;
    final double descSize = width * 0.04;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: height * 0.5,
              width: double.infinity, // Image ko container mein fit karne ke liye
              child: Image.asset(
                'assets/images/welcome.png',
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: height * 0.04),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WELCOME TO\nISLAND PASS',
                    style: AppTextStyle.poppins(
                      size: titleSize, // Responsive Size
                      weight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  Text(
                    'Discover curated island experiences,\nhidden gems, beach clubs, restaurants\nand unforgettable tropical moments.',
                    style: AppTextStyle.poppins(
                      size: descSize, // Responsive Size
                      weight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(height: height * 0.04),
                  AppButton(
                    text: 'Customer',
                    onTap: () {
                      Get.to(
                            () => const AuthScreen(),
                        duration: Duration.zero,
                        transition: Transition.noTransition,
                      );
                    },
                  ),
                  SizedBox(height: height * 0.01),
                  OnButton(
                    text: 'Buisness',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}