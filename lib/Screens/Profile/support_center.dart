import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // AppBar navigation fallback ke liye
import 'package:island_pass/custom_widgets/app_colors.dart';

class SupportCenterScreen extends StatefulWidget {
  const SupportCenterScreen({super.key});

  @override
  State<SupportCenterScreen> createState() => _SupportCenterScreenState();
}

class _SupportCenterScreenState extends State<SupportCenterScreen> {
  // Controller to capture support request messages
  final TextEditingController _messageController = TextEditingController();

  // State variable to update character count dynamically
  int _charCount = 0;
  final int _maxChars = 100;

  @override
  void initState() {
    super.initState();
    _messageController.addListener(_updateCharCount);
  }

  void _updateCharCount() {
    setState(() {
      _charCount = _messageController.text.length;
    });
  }

  @override
  void dispose() {
    _messageController.removeListener(_updateCharCount);
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Dynamic media query bounds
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
                "Help & Support", // Matches header exactly
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Find support when you need it", // Matches subtitle exactly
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
          child: Column(
            children: [
              SizedBox(height: height * 0.03),

              /// --- MULTILINE INPUT AREA CONTAINER ---
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                child: Container(
                  width: double.infinity,
                  height: height * 0.26, // Scaled box size mapping Figma presentation
                  padding: EdgeInsets.all(width * 0.05),
                  decoration: BoxDecoration(
                    color: AppColors.grey.withValues(alpha :0.7), // Theme grey matching fill
                    borderRadius: BorderRadius.circular(18), // High smoothness curves
                  ),
                  child: Column(

                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _messageController,
                          maxLength: _maxChars,
                          maxLines: null, // Box handles multiline flow naturally
                          keyboardType: TextInputType.multiline,
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w400,
                          ),
                          decoration: InputDecoration(
                            hintText: "Try asking what you want: How can I .....",
                            hintStyle: GoogleFonts.poppins(
                              color: const Color(0xFF575757),
                              fontSize: width * 0.030,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            contentPadding: EdgeInsets.zero,
                            counterText: "", // Disables native bottom counter
                          ),
                        ),
                      ),

                      // Custom Floating Real-time Counter alignment
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          "$_charCount/$_maxChars",
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF575757),
                            fontSize: width * 0.034,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: height * 0.04),

              /// 1. Call Helpline Option
              _buildSupportTile(
                context: context,
                title: "Call Helpline",
                onTap: () {
                  // Functionality hook: Integrate launcher logic here
                  debugPrint("Call Helpline Clicked");
                },
              ),

              /// 2. Payment Issues Option
              _buildSupportTile(
                context: context,
                title: "Payment Issues",
                onTap: () {
                  debugPrint("Payment Issues Clicked");
                },
              ),

              /// 3. Terms & Conditions Option
              _buildSupportTile(
                context: context,
                title: "Terms & Conditions",
                onTap: () {
                  debugPrint("Terms & Conditions Clicked");
                },
              ),

              /// 4. Privacy Policy Option
              _buildSupportTile(
                context: context,
                title: "Privacy Policy",
                onTap: () {
                  debugPrint("Privacy Policy Clicked");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --- PRIVATE COMPONENT: RESPONSIVE SUPPORT LIST ITEM TILE ---
  Widget _buildSupportTile({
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
              horizontal: width * 0.055, // 5.5% side bounds spacing
              vertical: height * 0.024,  // Row padding scales beautifully on any mobile device
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: width * 0.042,
                  color: AppColors.black,
                ),
              ],
            ),
          ),
        ),
        Divider(
          color: AppColors.lightwhite.withValues(alpha: 0.4),
          height: 1,
          thickness: 1,
        ),
      ],
    );
  }
}