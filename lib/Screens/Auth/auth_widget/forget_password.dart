import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/Screens/Auth/auth_widget/verification_screen.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

import '../../../custom_widgets/app_buttons.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;


    const Color pageBgColor = AppColors.bgcolor;

    return Scaffold(
      backgroundColor: pageBgColor,

      /// -------------------------------------------
      /// 1. APP BAR (BACK BUTTON, TITLE & SUBTITLE)
      /// -------------------------------------------
      appBar: AppBar(
        backgroundColor: pageBgColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        toolbarHeight: height * 0.12,

        titleSpacing: 0,
        leadingWidth: width * 0.22,
        leading: Padding(
          padding: EdgeInsets.only(left: width * 0.02, top: height * 0.01),
          child: Center(
            child: GestureDetector(
              onTap: () {
               Get.back();
              },
              child: Container(
                width: width * 0.13,
                height: width * 0.13,
                decoration:  BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF5CE1E6).withValues(alpha: 0.6), // Light turquoise splash circle
                ),
                child: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: width * 0.070,
                ),
              ),
            ),
          ),
        ),

        // Title and Subtitle dynamic positioning
        title: Padding(
          padding: EdgeInsets.only(top: height * 0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                "Forgot password?",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: width * 0.060,
                  fontWeight: FontWeight.w700, // Bold font
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Enter your email to reset password",
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: width * 0.034,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),

      /// -------------------------------------------
      /// 2. BODY CONTENT (ILLUSTRATION & FORM)
      /// -------------------------------------------
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),

              /// Center Illustration Image
              Center(
                child: SizedBox(
                  height: height * 0.45, // Responsive height for vector
                  child: Image.asset(
                    "assets/images/forget_password.png", // 👈 Yahan apna image path dain
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              SizedBox(height: height * 0.05),

              /// Custom Email TextField
              EmailTextField(
                hintText: 'Email Address',
                controller: _emailController,
                width: double.infinity,
                height: height * 0.065,
              ),

              SizedBox(height: height * 0.04),

              AppButton(
                text: 'Continue',
                onTap: () {
                  Get.to(
                        () => const VerificationScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
              ),

              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }
}