import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:island_pass/Screens/Profile/edit_profile.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

import '../Auth/auth_widget/change_password.dart';
import '../Auth/auth_widget/privacy_policy.dart';
import '../Auth/auth_widget/terms_condition.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Responsive layout ke liye dimensions
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgcolor,

      /// --- CUSTOM RESPONSIVE APP BAR ---
      appBar: AppBar(
        backgroundColor: AppColors.bgcolor,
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
                  color: AppColors.blue.withValues(alpha :0.6),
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
        title: Padding(
          padding: EdgeInsets.only(top: height * 0.015),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Account Settings",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Personal details & passwords",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),

      /// --- SCREEN BODY ---
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(top: height * 0.02),
          child: Column(
            children: [

              /// Edit Profile Option
              _buildSettingTile(
                context: context,
                title: "Edit Profile",
                onTap: () {
                  Get.to(
                        () => EditProfileScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
              ),

              /// Change Password Option
              _buildSettingTile(
                context: context,
                title: "Change Passowrd", // Figma ke spelling ke mutabiq
                onTap: () {
                  Get.to(
                        () => ChangePasswordScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
              ),

              /// Terms & Conditions Option
              _buildSettingTile(
                context: context,
                title: "Terms & Conditions",
                onTap: () {
                  Get.to(
                        () => TermsAndConditionsScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
              ),

              /// Privacy Policy Option
              _buildSettingTile(
                context: context,
                title: "Privacy Policy",
                onTap: () {
                  Get.to(
                        () => PrivacyPolicyScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --- HELPER WIDGET FOR RESPONSIVE LIST TILE ---
  Widget _buildSettingTile({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        InkWell(
          onTap: onTap,
          splashColor: AppColors.blue.withValues(alpha :0.1),
          highlightColor: Colors.transparent,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05, // 5% Responsive horizontal padding
              vertical: height * 0.025, // Responsive height spacing for rows
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Text Title
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: width * 0.040, // Responsive font size (~16px)
                    fontWeight: FontWeight.w500,
                  ),
                ),
                // Arrow Right Icon
                Icon(
                  Icons.arrow_forward_ios,
                  size: width * 0.045, // Responsive icon size
                  color: AppColors.black,
                ),
              ],
            ),
          ),
        ),
        // Bottom divider line for item separation
        Divider(
          color: AppColors.lightwhite.withValues(alpha: 0.4),
          height: 1,
          thickness: 1,
          indent: 0,
          endIndent: 0,
        ),
      ],
    );
  }
}