import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  // Text Editing Controllers
  final TextEditingController _firstNameController = TextEditingController(text: "Jimson");
  final TextEditingController _lastNameController = TextEditingController(text: "Bravo Hick");
  final TextEditingController _emailController = TextEditingController(text: "jimsonbravohick@gmail.com");

  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  // Camera ya Files se image pick karne ka function
  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80, // Image size optimize karne ke liye
      );
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      debugPrint("Error picking image: $e");
    }
  }

  // --- CUSTOM RESPONSIVE BOTTOM SHEET ---
  void _showImagePickerBottomSheet(BuildContext context, double width, double height) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.bgcolor, // App theme color
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.06,
              vertical: height * 0.03,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Top drag handle bar
                Container(
                  width: width * 0.12,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.grey2,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(height: height * 0.025),
                Text(
                  "Select Profile Picture",
                  style: GoogleFonts.poppins(
                    fontSize: width * 0.045,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                SizedBox(height: height * 0.03),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // CAMERA OPTION
                    _buildPickerOption(
                      icon: Icons.camera_alt_rounded,
                      label: "Camera",
                      width: width,
                      onTap: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.camera);
                      },
                    ),
                    // FILES / GALLERY OPTION
                    _buildPickerOption(
                      icon: Icons.folder_rounded,
                      label: "Files",
                      width: width,
                      onTap: () {
                        Navigator.pop(context);
                        _pickImage(ImageSource.gallery);
                      },
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        );
      },
    );
  }

  // Helper widget bottom sheet buttons ke liye
  Widget _buildPickerOption({
    required IconData icon,
    required String label,
    required double width,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width * 0.16,
            height: width * 0.16,
            decoration: BoxDecoration(
              color: AppColors.blue.withValues(alpha :0.2),
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.blue.withValues(alpha :0.5), width: 1),
            ),
            child: Icon(icon, color: AppColors.blue, size: width * 0.07),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: width * 0.035,
              fontWeight: FontWeight.w500,
              color: AppColors.black,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                "Edit Profile",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Change your personal details",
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

      /// --- BODY ---
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            children: [
              SizedBox(height: height * 0.02),

              /// --- PROFILE IMAGE SECTION ---
              Center(
                child: Column(
                  children: [
                    Stack(
                      children: [
                        // Avatar Display
                        Container(
                          width: width * 0.42,
                          height: width * 0.42,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: _imageFile != null
                                ? DecorationImage(
                              image: FileImage(_imageFile!),
                              fit: BoxFit.cover,
                            )
                                : const DecorationImage(
                              image: AssetImage('assets/images/h0.png'), // Replace with network/asset image path
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        // Camera Action Icon Button
                        Positioned(
                          bottom: width * 0.01,
                          right: width * 0.01,
                          child: GestureDetector(
                            onTap: () => _showImagePickerBottomSheet(context, width, height),
                            child: Container(
                              width: width * 0.11,
                              height: width * 0.11,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                //color: AppColors.blue.withValues(alpha :0.75),
                                image: DecorationImage(
                                    image: AssetImage("assets/images/heart.png")
                                ),
                                border: Border.all(color: Colors.white, width: 1.5),
                              ),
                              child: Icon(
                                Icons.camera_alt_rounded,
                                color: Colors.white,
                                size: width * 0.05,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: height * 0.015),
                    Text(
                      "Edit Profile Picture",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.034,
                        fontWeight: FontWeight.w400,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),

              /// --- INPUT FIELDS SECTION ---
              _buildResponsiveField(
                controller: _firstNameController,
                width: width,
                height: height,
              ),
              SizedBox(height: height * 0.01),
              _buildResponsiveField(
                controller: _lastNameController,
                width: width,
                height: height,
              ),
              SizedBox(height: height * 0.01),
              _buildResponsiveField(
                controller: _emailController,
                width: width,
                height: height,
                keyboardType: TextInputType.emailAddress,
              ),

              SizedBox(height: height * 0.06),

              /// --- SAVE CHANGES BUTTON (AppButton) ---
              // Note: Yahan aapki pre-defined AppButton call ho rahi hai jo full width aur custom layout handle karti hai.
              GestureDetector(
                onTap: () {
                  // Save Form Changes Logic
                  debugPrint("Saved Details: ${_firstNameController.text}, ${_lastNameController.text}, ${_emailController.text}");
                },
                child: Container(
                  height: 50,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.blue,
                  ),
                  child: Center(
                    child: Text(
                      "Save Changes",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  /// --- CUSTOM RESPONSIVE DESIGN TEXT FIELD CONTAINER ---
  Widget _buildResponsiveField({
    required TextEditingController controller,
    required double width,
    required double height,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Container(
      width: double.infinity,
      height: height * 0.08, // Responsive box height
      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
      decoration: BoxDecoration(
        color: AppColors.grey.withValues(alpha :0.7), // Figma grey theme representation
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontWeight: FontWeight.w500,
                fontSize: width * 0.038,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Icon(
            Icons.edit_outlined,
            color: AppColors.black,
            size: width * 0.05,
          ),
        ],
      ),
    );
  }
}