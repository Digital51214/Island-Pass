import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

import '../../../custom_widgets/app_buttons.dart';


class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  // 6 digit OTP ke liye controllers aur focus nodes
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());

  @override
  void dispose() {
    for (var controller in _controllers) { controller.dispose(); }
    for (var node in _focusNodes) { node.dispose(); }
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
              onTap: () => Get.back(),
              child: Container(
                width: width * 0.13,
                height: width * 0.13,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF5CE1E6).withValues(alpha: 0.6),
                ),
                child: Icon(Icons.arrow_back, color: Colors.white, size: width * 0.070),
              ),
            ),
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(top: height * 0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Verify Your Email",
                  style: GoogleFonts.poppins(color: Colors.black,
                      fontSize: width * 0.057, fontWeight: FontWeight.w700)),
              SizedBox(height: height * 0.004),
              Text("Enter the 6 digit verification code",
                  style: GoogleFonts.poppins(color: Colors.black,
                      fontSize: width * 0.032, fontWeight: FontWeight.w400)),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Column(
          children: [
            SizedBox(height: height * 0.04),
            // Illustration Image
            Image.asset("assets/images/verification.png", height: height * 0.45),
            SizedBox(height: height * 0.03),

            // OTP Input Fields
            Padding(
              padding: EdgeInsets.only(left: width * 0.03),
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 3,
                children: List.generate(6, (index) => _buildOTPField(index, width)),
              ),
            ),

            SizedBox(height: height * 0.04),
            // Resend Code text
            RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(color: Colors.black, fontSize: width * 0.035),
                children: [
                  const TextSpan(text: "Did'nt you receive any code? "),
                  TextSpan(
                    text: "Resend code",
                    style: TextStyle(color: Color(0xFF189599),
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: height * 0.04),
            AppButton(text: 'Continue', onTap: () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildOTPField(int index, double width) {
    return SizedBox(
      width: width * 0.13,
      height: width * 0.13,
      child: TextFormField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        onChanged: (value) {
          if (value.isNotEmpty) {
            if (index < 5) _focusNodes[index + 1].requestFocus();
          } else {
            if (index > 0) _focusNodes[index - 1].requestFocus();
          }
        },
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        cursorColor: AppColors.blue,
        cursorHeight: width * 0.07,
        maxLength: 1,
        style: TextStyle(fontSize: width * 0.05, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: AppColors.blue.withValues(alpha: 0.2),
          focusedBorder:  OutlineInputBorder(borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Color(0xFF5CE1E6))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Color(0xFF5CE1E6))),
        ),
      ),
    );
  }
}