import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/bottombar_screen/main_screen.dart';

import '../../custom_widgets/app_buttons.dart';
import '../../custom_widgets/app_colors.dart';
import 'auth_widget/forget_password.dart';
import 'auth_widget/privacy_policy.dart';
import 'auth_widget/terms_condition.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Toggle state
  bool _isSignIn = true;

  // Checkbox states
  bool _rememberMe = false;
  bool _isAgreed = false;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    // Background color jo image aur glass ke baad solid ho jayega
    const Color solidBgColor = Color(0xFFE5E5E5);

    return Scaffold(
      backgroundColor: solidBgColor,
      body: SizedBox(
        width: width,
        height: height,
        child: Stack(
          children: [

            /// -------------------------------------------
            /// 1. BACKGROUND IMAGE LAYER
            /// -------------------------------------------
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: height * 0.55,
              // Screen ke upper 55% hissay par image
              child: Image.asset(
                "assets/images/signup.png", // 👈 Yahan apna image path dain
                fit: BoxFit.cover,
              ),
            ),

            /// -------------------------------------------
            /// 2. IMAGE BOTTOM SHADOW / FADE
            /// -------------------------------------------
            Positioned(
              top: height * 0.35,
              left: 0,
              right: 0,
              height: height * 0.20,
              // Image ke aakhri hissay par gradient
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      solidBgColor.withValues(alpha :0.7),
                      solidBgColor,
                      // End par puri tarah solid taake blend ho jaye
                    ],
                  ),
                ),
              ),
            ),

            /// Close Button (Top Right)
            Positioned(
              top: height * 0.06,
              right: width * 0.05,
              child: GestureDetector(
                onTap: (){
                  Get.to(
                        () => const MainScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
                child: IconButton(
                  icon: Icon(
                      Icons.close, color: Colors.white, size: width * 0.08),
                  onPressed: () {},
                ),
              ),
            ),

            /// -------------------------------------------
            /// 3. GLASS EFFECT BOTTOM SHEET
            /// -------------------------------------------
            Align(
              alignment: Alignment.bottomCenter,
              child: ClipRRect(
                // 👉 Sirf Oopar Wale Corners Rounded
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(width * 0.1),
                  topRight: Radius.circular(width * 0.1),
                ),
                child: BackdropFilter(
                  // 👉 Glassmorphism Blur Effect
                  filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
                  child: Container(
                    width: width,
                    height: height * 0.72,
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Colors.white.withValues(alpha :0.5),
                            width: 1.5),
                      ),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFFCCCCCC).withValues(alpha :0.7),
                          Color(0xFFCCCCCC).withValues(alpha :0.7),
                        ],
                        stops: const [0.0, 0.0],
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: Column(
                        children: [
                          SizedBox(height: height * 0.02),

                          /// -------------------------------------------
                          /// TAB BAR (SIGN IN | SIGN UP)
                          /// -------------------------------------------
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildTabButton("Sign In", true, width),
                              _buildTabButton("Sign Up", false, width),
                            ],
                          ),

                          SizedBox(height: height * 0.010),

                          // Animated Underline
                          Stack(
                            children: [
                              Container(
                                height: height * 0.003,
                                width: width * 0.88,
                                color: Colors.white.withValues(alpha :0.9),
                              ),
                              AnimatedPositioned(
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                                left: _isSignIn ? 0 : (width * 0.88) / 2,
                                child: Container(
                                  height: height * 0.003,
                                  width: (width * 0.88) / 2,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: height * 0.035),

                          /// -------------------------------------------
                          /// DYNAMIC FORMS WITH ANIMATION
                          /// -------------------------------------------
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            transitionBuilder: (Widget child,
                                Animation<double> animation) {
                              return FadeTransition(
                                  opacity: animation, child: child);
                            },
                            child: _isSignIn
                                ? _buildSignInForm(width, height)
                                : _buildSignUpForm(width, height),
                          ),

                          SizedBox(height: height * 0.03),

                          /// -------------------------------------------
                          /// OR DIVIDER
                          /// -------------------------------------------
                          Row(
                            children: [
                              Expanded(child: Divider(color:
                              Colors.black.withValues(alpha :0.5))),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.04),
                                child: Text(
                                  'or',
                                  style: GoogleFonts.poppins(
                                    color: Colors.black.withValues(alpha :0.9),
                                    fontSize: width * 0.038,
                                  ),
                                ),
                              ),
                              Expanded(child: Divider(color:
                              Colors.black.withValues(alpha :0.5))),
                            ],
                          ),

                          SizedBox(height: height * 0.03),

                          /// -------------------------------------------
                          /// SOCIAL BUTTONS
                          /// -------------------------------------------
                          _buildSocialButton(
                            icon: Icons.apple,
                            text: 'Continue with Apple',
                            bgColor: Colors.black,
                            textColor: Colors.white,
                            iconColor: Colors.white,
                            width: width,
                            height: height,
                          ),
                          SizedBox(height: height * 0.010),
                          _buildSocialButton(
                            //icon: Icons.g_mobiledata_rounded,
                            imagePath: "assets/images/google.png",
                            text: 'Continue with Google',
                            bgColor: Colors.white,
                            textColor: Colors.black,
                            iconColor: Colors.red,
                            width: width,
                            height: height,
                          ),
                          SizedBox(height: height * 0.010),
                          _buildSocialButton(
                            icon: Icons.facebook,
                            text: 'Continue with Facebook',
                            bgColor: Colors.white,
                            textColor: Colors.black,
                            iconColor: Colors.blue,
                            width: width,
                            height: height,
                          ),

                          SizedBox(height: height * 0.04),

                          /// -------------------------------------------
                          /// MAIN ACTION BUTTON
                          /// -------------------------------------------
                          AppButton(
                            text: _isSignIn ? 'Sign In' : 'Sign Up',
                            onTap: (){
                              Get.to(
                                    () => const MainScreen(),
                                duration: Duration.zero,
                                transition: Transition.noTransition,
                              );
                            },
                          ),

                          SizedBox(height: height * 0.04), // Bottom Spacing
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ----- TAB BUTTON BUILDER -----
  Widget _buildTabButton(String text, bool isSignInTab, double width) {
    bool isActive = _isSignIn == isSignInTab;
    return GestureDetector(
      onTap: () {
        setState(() {
          _isSignIn = isSignInTab;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: width * 0.4,
        padding: EdgeInsets.symmetric(vertical: width * 0.02),
        child: Center(
          child: Text(
            text,
            style: GoogleFonts.poppins(
              fontSize: width * 0.045,
              fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
              color: isActive ? Colors.black : Colors.white.withValues(alpha :0.9),
            ),
          ),
        ),
      ),
    );
  }

  /// ----- SIGN IN FORM -----
  Widget _buildSignInForm(double width, double height) {
    return Column(
      key: const ValueKey("SignIn"),
      children: [
        EmailTextField(hintText: 'Email Address',
            width: double.infinity, height: height * 0.065),
        SizedBox(height: height * 0.010),
        PasswordTextField(hintText: 'Password', height: height * 0.065),
        SizedBox(height: height * 0.010),

        // Remember Me & Forgot Password
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _rememberMe = !_rememberMe),
                  child: Container(
                    width: width * 0.05,
                    height: width * 0.05,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: _rememberMe ? Color(0xFFC5C5C5) : Colors
                          .transparent,
                      border: Border.all(color: _rememberMe ?
                      Color(0xFFC5C5C5) : const Color(0xFFC5C5C5)),
                    ),
                    child: _rememberMe ? Icon(Icons.check,
                        size: width * 0.035, color: AppColors.blue) : null,
                  ),
                ),
                SizedBox(width: width * 0.02),
                Text(
                  "Remember Me",
                  style: GoogleFonts.poppins(fontSize: width * 0.035,
                    fontWeight: FontWeight.w500, color: Colors.black87,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: (){
                Get.to(
                      () => const ForgotPasswordScreen(),
                  duration: Duration.zero,
                  transition: Transition.noTransition,
                );
              },
              child: Text(
                "Forgot Password?",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.035,
                  fontWeight: FontWeight.w600,
                  color: AppColors.blue,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.blue,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// ----- SIGN UP FORM -----
  Widget _buildSignUpForm(double width, double height) {
    return Column(
      key: const ValueKey("SignUp"),
      children: [
        EmailTextField(hintText: 'Full Name',
            width: double.infinity, height: height * 0.065),
        SizedBox(height: height * 0.010),
        EmailTextField(hintText: 'Email Address',
            width: double.infinity, height: height * 0.065),
        SizedBox(height: height * 0.010),
        PasswordTextField(hintText: 'Create Password',
            height: height * 0.065),
        SizedBox(height: height * 0.010),

        // Terms & Conditions
        Row(
          children: [
            GestureDetector(
              onTap: () => setState(() => _isAgreed = !_isAgreed),
              child: Container(
                width: width * 0.05,
                height: width * 0.05,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isAgreed ? Color(0xFFC5C5C5) : Colors.transparent,
                  border: Border.all(
                      color: _isAgreed ? Color(0xFFC5C5C5) : const Color(
                          0xFFC5C5C5)),
                ),
                child: _isAgreed
                    ? Icon(
                    Icons.check, size: width * 0.035, color: AppColors.blue)
                    : null,
              ),
            ),
            SizedBox(width: width * 0.02),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(fontSize: width * 0.032,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87),
                  children: [
                    TextSpan(text: "I agree with "),
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(
                                () => const TermsAndConditionsScreen(),
                            duration: Duration.zero,
                            transition: Transition.noTransition,
                          );
                        },
                      text: "terms & conditions",
                      style: GoogleFonts.poppins(color: AppColors.blue,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline),
                    ),
                    TextSpan(text: " & "),
                    TextSpan(
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.to(
                                () => const PrivacyPolicyScreen(),
                            duration: Duration.zero,
                            transition: Transition.noTransition,
                          );
                        },
                      text: "privacy policy",
                      style: GoogleFonts.poppins(color: AppColors.blue,
                          fontWeight: FontWeight.w600,
                          decoration: TextDecoration.underline),

                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// ----- SOCIAL BUTTON BUILDER -----
  Widget _buildSocialButton({
    IconData? icon,
    String? imagePath,
    required String text,
    required Color bgColor,
    required Color textColor,
    Color? iconColor,
    required double width,
    required double height,
  }) {

    Widget leadingWidget;
    if (imagePath != null && imagePath.isNotEmpty) {
      leadingWidget = Image.asset(
        imagePath,
        height: width * 0.06,
        width: width * 0.06,
        fit: BoxFit.contain,
      );
    } else if (icon != null) {
      leadingWidget = Icon(icon, color: iconColor, size: width * 0.06);
    } else {
      leadingWidget =
      const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      height: height * 0.065,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: leadingWidget,
        label: Text(
          text,
          style: GoogleFonts.poppins(
              color: textColor,
              fontSize: width * 0.038,
              fontWeight: FontWeight.w500
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(width * 0.5),
          ),
        ),
      ),
    );
  }
}