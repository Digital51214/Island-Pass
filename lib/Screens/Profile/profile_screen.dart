import 'dart:ui'; // BackdropFilter blur effect ke liye zaroori hai
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/Screens/Auth/auth_screen.dart';
import 'package:island_pass/Screens/Profile/account_setting.dart';
import 'package:island_pass/Screens/Profile/rate_screen.dart';
import 'package:island_pass/Screens/Profile/support_center.dart';

// Agar aap apna custom color file use karna chahein:
// import 'package:island_pass/custom_widgets/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Exact design colors from "Profile Screen.png"
  final Color bgColor = const Color(0xFFFAF9F6); // Warm canvas off-white background
  final Color darkText = const Color(0xFF111111); // Bold dark text
  final Color greyText = const Color(0xFF666666); // Subtitles text
  final Color dividerColor = const Color(0xFF1A1A1A).withValues(alpha: 0.4); // Light thin full-width dividers
  final Color switchBlue = const Color(0xFF5CE1E6); // Exact Royal Blue matching active elements
  final Color logoutRed = const Color(0xFFD32F2F); // Red color for logout trigger

  bool isNotificationEnabled = true;

  /// -----------------------------------------------------------------
  /// BLURRED LOGOUT DIALOG BOX (MATCHES "Logout Screen.png")
  /// -----------------------------------------------------------------
  void _showLogoutDialog(BuildContext context, double width, double height) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "LogoutDialog",
      barrierColor: Colors.black.withValues(alpha :0.15), // Light dim background overlay
      transitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, anim1, anim2) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8), // Perfect background blur
          child: Center(
            child: Container(
              width: width * 0.78, // Fully responsive dialog container width
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(width * 0.045),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: height * 0.025),
                  // Dialog Title
                  Text(
                    "Logout",
                    style: GoogleFonts.poppins(
                      color: logoutRed,
                      fontSize: width * 0.042,
                      fontWeight: FontWeight.w600,
                      decoration: TextDecoration.none,
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  // Dialog Message
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                    child: Text(
                      "Are you sure you want to logout?",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: darkText,
                        fontSize: width * 0.038,
                        fontWeight: FontWeight.w400,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.025),

                  // Horizontal Separation Line
                  Container(height: 1, color: dividerColor),

                  // Action Row (Cancel & Confirm)
                  Row(
                    children: [
                      // Cancel Button
                      Expanded(
                        child: GestureDetector(
                          onTap: () => Navigator.pop(context), // Dismisses dialog smoothly
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: height * 0.018),
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              "Cancel",
                              style: GoogleFonts.poppins(
                                color: greyText,
                                fontSize: width * 0.038,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Vertical Divider Line between buttons
                      Container(width: 1, height: height * 0.055, color: dividerColor),

                      // Confirm Button
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.to(
                                  () => const AuthScreen(),
                              duration: Duration.zero,
                              transition: Transition.noTransition,
                            );
                          },
                          child: Container(
                            padding: EdgeInsets.symmetric(vertical: height * 0.018),
                            color: Colors.transparent,
                            alignment: Alignment.center,
                            child: Text(
                              "Confirm",
                              style: GoogleFonts.poppins(
                                color: switchBlue,
                                fontSize: width * 0.038,
                                fontWeight: FontWeight.w600,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFF6F5EE),
      body: SafeArea(
        child: SingleChildScrollView(
          //physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.03),

              /// -----------------------------------
              /// HEADER SECTION
              /// -----------------------------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Profile",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.058,
                        fontWeight: FontWeight.w700,
                        color: darkText,
                        //letterSpacing: -0.5,
                      ),
                    ),
                    // SizedBox(height: height * 0.002),
                    Text(
                      "Account settings & Profile view",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w500,
                        color: darkText,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.035),

              /// -----------------------------------
              /// PROFILE AVATAR & USER DETAILS
              /// -----------------------------------
              Center(
                child: Column(
                  children: [
                    Container(
                      width: width * 0.40,
                      height: width * 0.40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage("assets/images/h0.png"), // Main Avatar
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: height * 0.013),
                    Text(
                      "Jimson Bravo",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.050,
                        fontWeight: FontWeight.w700,
                        color: darkText,
                      ),
                    ),
                    SizedBox(height: height * 0.001),
                    Text(
                      "jimsonbravohick@gmail.com",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.033,
                        color: darkText,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.045),

              /// -----------------------------------
              /// SETTINGS HEADING
              /// -----------------------------------
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                child: Text(
                  "Settings",
                  style: GoogleFonts.poppins(
                    fontSize: width * 0.052,
                    fontWeight: FontWeight.w700,
                    color: darkText,
                  ),
                ),
              ),
              SizedBox(height: height * 0.010),

              /// -----------------------------------
              /// FULL SCREEN EDGE-TO-EDGE SETTINGS LIST
              /// -----------------------------------
              Container(
                width: double.infinity,
                color: Colors.transparent,
                child: Column(
                  spacing: 3,
                  children: [
                    // First line right above Account Settings row

                    _buildSettingsRow(
                      title: "Account Settings",
                      width: width,
                      height: height,
                      onTap: () {
                          Get.to(
                                () => AccountSettingsScreen(),
                            duration: Duration.zero,
                            transition: Transition.noTransition,
                          );
                      },
                    ),
                    Container(height: 1, color: dividerColor),

                    _buildSettingsRow(
                      title: "Payment Method",
                      width: width,
                      height: height,
                      onTap: () {},
                    ),
                    Container(height: 1, color: dividerColor),

                    // Special Notifications Row with Interactive Custom Switch
                    _buildNotificationRow(width: width, height: height),
                    Container(height: 1, color: dividerColor),

                    _buildSettingsRow(
                      title: "Support Center",
                      width: width,
                      height: height,
                      onTap: () {
                        Get.to(
                              () => SupportCenterScreen(),
                          duration: Duration.zero,
                          transition: Transition.noTransition,
                        );
                      },
                    ),
                    Container(height: 1, color: dividerColor),

                    _buildSettingsRow(
                      title: "Rate the App",
                      width: width,
                      height: height,
                      onTap: () {
                        Get.to(
                              () => RatingScreen(),
                          duration: Duration.zero,
                          transition: Transition.noTransition,
                        );
                      },
                    ),
                    Container(height: 1, color: dividerColor),

                    // Logout Row (No Chevron icon, clean red alignment)
                    _buildLogoutRow(
                      title: "Logout",
                      width: width,
                      height: height,
                      onTap: () => _showLogoutDialog(context, width, height),
                    ),
                  ],
                ),
              ),
              SizedBox(height: height * 0.04),
            ],
          ),
        ),
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// REUSABLE SETTINGS ROW
  /// -----------------------------------------------------------------
  Widget _buildSettingsRow({
    required String title,
    required double width,
    required double height,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        color: Colors.transparent, // Pure tap area extension
        padding: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: height * 0.022),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: GoogleFonts.poppins(
                color: darkText,
                fontSize: width * 0.038,
                fontWeight: FontWeight.w500,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: darkText,
              size: width * 0.042,
            ),
          ],
        ),
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// NOTIFICATION ROW WITH CORRECT COLOR TUNED SWITCH
  /// -----------------------------------------------------------------
  Widget _buildNotificationRow({required double width, required double height}) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.002),
      color: Colors.transparent,
      child: Row(
        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(width: width * 0.03,),
          Text(
            "Notifications",
            style: GoogleFonts.poppins(
              color: darkText,
              fontSize: width * 0.038,
              fontWeight: FontWeight.w500,
            ),
          ),
          Spacer(),
          Transform.scale(
            scale: width * 0.0022, // Keeps layout components highly responsive
            child: Switch(
              value: isNotificationEnabled,
              activeColor: Colors.white,
              activeTrackColor: switchBlue, // Adjusted Royal Blue color
              inactiveTrackColor: Colors.grey.shade300,
              onChanged: (bool value) {
                setState(() {
                  isNotificationEnabled = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// LOGOUT ROW TERMINAL
  /// -----------------------------------------------------------------
  Widget _buildLogoutRow({
    required String title,
    required double width,
    required double height,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: height * 0.022),
        child: Text(
          title,
          style: GoogleFonts.poppins(
            color: logoutRed,
            fontSize: width * 0.038,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}