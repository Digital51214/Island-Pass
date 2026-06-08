import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // AppBar navigation back arrow flow ke liye
import 'package:island_pass/custom_widgets/app_colors.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen> {
  // Controller to hold the typed feedback description text
  final TextEditingController _feedbackController = TextEditingController();

  // Rating state logic: holds the number of selected stars (0 to 6)
  int _currentRating = 2; // Figma screen ke mutabiq default 2 stars filled hain

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Media Query configurations for a 100% responsive design layout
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
                "Rate The App",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Show your best response for using this app",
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
          padding: EdgeInsets.symmetric(horizontal: width * 0.06),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: height * 0.02),

              /// --- CENTER VECTOR ILLUSTRATION PLACEHOLDER ---
              Center(
                child: Image.asset(
                  "assets/images/rate.png",
                  width: width * 0.65,
                  height: height * 0.28,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: width * 0.65,
                      height: height * 0.28,
                      decoration: BoxDecoration(
                        color: AppColors.grey2.withValues(alpha :0.3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Center(
                        child: Icon(Icons.image_outlined, size: 50, color: Colors.grey),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: height * 0.03),

              /// --- EXPERIENCE QUESTION TEXT ---
              Text(
                "How was your experience?",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.047,
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: height * 0.02),

              /// --- INTERACTIVE RATING BAR (6 STARS) ---
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  int starValue = index + 1;
                  bool isFilled = starValue <= _currentRating;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _currentRating = starValue;
                      });
                      debugPrint("Selected Rating: $_currentRating Stars");
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.003),
                      child: Icon(
                        isFilled ? Icons.star : Icons.star_border_purple500_outlined,
                        color: isFilled ? AppColors.blue : AppColors.blue.withValues(alpha: 0.6) , // Theme turquoise matching Figma fill and border accents
                        size: width * 0.13, // Responsive star sizing
                      ),
                    ),
                  );
                }),
              ),

              SizedBox(height: height * 0.035),

              /// --- FEEDBACK DESCRIPTION FIELD CONTAINER ---
              Container(
                width: double.infinity,
                height: height * 0.18, // Responsive box scale
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.05,
                  vertical: height * 0.015,
                ),
                decoration: BoxDecoration(
                  color: AppColors.grey.withValues(alpha :0.7), // Standard input gray capsule fill
                  borderRadius: BorderRadius.circular(18),
                ),
                child: TextFormField(
                  controller: _feedbackController,
                  maxLines: null, // Box handles multi-lines
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: width * 0.038,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: InputDecoration(
                    hintText: "Show your feedbck....", // Kept spelling exactly matching Figma text element
                    hintStyle: GoogleFonts.poppins(
                      color: const Color(0xFF8A8A8A),
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w400,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),

              SizedBox(height: height * 0.04),

              /// --- SUBMIT BUTTON ---
              GestureDetector(
                onTap: () {
                  // Final submission logic execution block
                  debugPrint("Rating Submitted: $_currentRating Stars");
                  debugPrint("Feedback: ${_feedbackController.text}");
                },
                child: Container(
                  height: 52,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: AppColors.blue,
                  ),
                  child: Center(
                    child: Text(
                      "Submit",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.042,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}