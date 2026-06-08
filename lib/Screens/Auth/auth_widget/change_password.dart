import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

import '../../../custom_widgets/app_buttons.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  // Functional Controllers to hold passwords data
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Visibility toggles independently for all three fields
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Media Query variables for making UI completely responsive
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
              Text(
                "Change Password",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Change your password",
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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.06), // Responsive 6% horizontal safety scaling
          child: Column(
            children: [
              SizedBox(height: height * 0.03),

              PasswordTextField(hintText: 'Enter Old Password',
                  height: height * 0.065,),
              SizedBox(height: height * 0.01), // Responsive relative vertical spacing

              /// 2. ENTER NEW PASSWORD FIELD
              PasswordTextField(hintText: 'Enter New Password',
                  height: height * 0.065),
              SizedBox(height: height * 0.01),

              PasswordTextField(hintText: 'Confirm New Password',
                  height: height * 0.065),

              SizedBox(height: height * 0.05),

              /// --- UPDATE PASSWORD BUTTON (AppButton Structure) ---
              GestureDetector(
                onTap: () {
                  // Functionality setup for handling validation & changes
                  if (_newPasswordController.text == _confirmPasswordController.text) {
                    debugPrint("Old Password: ${_oldPasswordController.text}");
                    debugPrint("New Password: ${_newPasswordController.text}");
                    // Call backend api here
                  } else {
                    debugPrint("Passwords do not match!");
                  }
                },
                child: Container(
                  height: 52, // Soft standard fixed height adjusted responsive context
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.blue, // Your custom turquoise theme color
                  ),
                  child: Center(
                    child: Text(
                      "Update Password",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.042, // Fully responsive text scaling (~16-17px)
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --- PRIVATE HELPER FOR COMPLETELY RESPONSIVE & FUNCTIONAL PASSWORD FIELD CONTAINER ---
  Widget _buildResponsivePasswordField({
    required String hintText,
    required TextEditingController controller,
    required bool obscureText,
    required double width,
    required double height,
    required VoidCallback onVisibilityToggle,
  }) {
    return Container(
      width: double.infinity,
      height: height * 0.075, // Responsive input block height matching figma scale
      padding: EdgeInsets.symmetric(horizontal: width * 0.05),
      decoration: BoxDecoration(
        color: AppColors.grey.withValues(alpha :0.7), // Perfect light grey matching background fill
        borderRadius: BorderRadius.circular(24), // Oval pill layout shape
      ),
      child: Center(
        child: TextFormField(
          controller: controller,
          obscureText: obscureText,
          style: GoogleFonts.poppins(
            color: AppColors.black,
            fontSize: width * 0.038, // Text size matches layout scaling
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: GoogleFonts.poppins(
              color: const Color(0xFF575757),
              fontSize: width * 0.035,
              fontWeight: FontWeight.w400,
            ),
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: EdgeInsets.zero, // Eliminates unexpected spacing inside container

            // Custom suffix icon based on your global icon theme styling inside figma
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                color: AppColors.black,
                size: width * 0.05,
              ),
              onPressed: onVisibilityToggle,
            ),
          ),
        ),
      ),
    );
  }
}