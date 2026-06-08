import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// Ensure this matches your AppColors file location
// import '../custom_widgets/app_colors.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  // Theme Colors matching the Screenshot
  final Color bgColor = const Color(0xFFF7F5F2); // Off-white background
  final Color cyanAccent = const Color(0xFF5CE1E6); // Bright Cyan
  final Color darkText = const Color(0xFF1A1A1A);

  // Variable to manage active tab (0: Upcoming, 1: Completed, 2: Cancelled)
  int selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFF6F5EE), // Extracted or AppColors.bgcolor
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              /// -----------------------------------
              /// HEADER TEXT
              /// -----------------------------------
              Text(
                "My Bookings",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.058,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              //SizedBox(height: height * 0.003),
              Text(
                "Book your vibes with Island Pass",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: darkText,
                ),
              ),

              SizedBox(height: height * 0.03),

              /// -----------------------------------
              /// FUNCTIONAL TABS
              /// -----------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildTabButton("Upcoming", 0, width, height),
                  _buildTabButton("Completed", 1, width, height),
                  _buildTabButton("Cancelled", 2, width, height),
                ],
              ),

              SizedBox(height: height * 0.03),

              /// -----------------------------------
              /// DYNAMIC LIST CONTENT
              /// -----------------------------------
              Expanded(
                child: _buildSelectedTabContent(width, height),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// TAB BUTTON WIDGET
  /// -----------------------------------------------------------------
  Widget _buildTabButton(String title, int index, double width, double height) {
    bool isActive = selectedTabIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedTabIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: width * 0.28,
        height: height * 0.045,
        decoration: BoxDecoration(
          // Active state uses solid cyan, inactive uses lighter cyan
          color: isActive ? cyanAccent : cyanAccent.withValues(alpha :0.4),
          borderRadius: BorderRadius.circular(width * 0.5),
        ),
        child: Center(
          child: Text(
            title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: width * 0.032,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// CONTENT SWITCHER
  /// -----------------------------------------------------------------
  Widget _buildSelectedTabContent(double width, double height) {
    if (selectedTabIndex == 0) {
      // UPCOMING TAB LIST
      return ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          _buildBookingCard(
            tagText: "Confirmed",
            imagePath: "assets/images/booking1.png", // Demo Image
            title: "Private Yacht Luxury Stay",
            date: "October 24,2026 . 17:30",
            price: "\$120",
            buttonText: "Manage Booking",
            actionIcon: Icons.share,
            width: width,
            height: height,
          ),
          _buildBookingCard(
            tagText: "Processing",
            imagePath: "assets/images/booking2.png", // Demo Image
            title: "Blue Room Snorkeling",
            date: "October 24,2026 . 17:30",
            price: "\$120",
            buttonText: "View Details",
            actionIcon: Icons.more_horiz,
            width: width,
            height: height,
          ),
          _buildBookingCard(
            tagText: "Upcoming",
            imagePath: "assets/images/booking3.png", // Demo Image
            title: "Beach Club",
            date: "October 24,2026 . 17:30",
            price: "\$120",
            buttonText: "Manage Booking",
            actionIcon: Icons.share,
            width: width,
            height: height,
          ),
        ],
      );
    } else if (selectedTabIndex == 1) {
      // COMPLETED TAB LIST
      return Center(
        child: Text(
          "No Completed Bookings Yet",
          style: GoogleFonts.poppins(fontSize: width * 0.04),
        ),
      );
    } else {
      // CANCELLED TAB LIST
      return Center(
        child: Text(
          "No Cancelled Bookings",
          style: GoogleFonts.poppins(fontSize: width * 0.04),
        ),
      );
    }
  }

  /// -----------------------------------------------------------------
  /// BOOKING CARD DESIGN
  /// -----------------------------------------------------------------
  Widget _buildBookingCard({
    required String tagText,
    required String imagePath,
    required String title,
    required String date,
    required String price,
    required String buttonText,
    required IconData actionIcon,
    required double width,
    required double height,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: height * 0.02),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(width * 0.06),
        // EXACT SHADOW AS REQUESTED: Blur 4, X 0, Y 0, Spread 0
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha :0.2), // Light shadow
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: Column(
        children: [
          // ----------------- TOP HALF: IMAGE & TAGS -----------------
          Container(
            height: height * 0.22, // Approximate half side relative to design
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(width * 0.06),
                topRight: Radius.circular(width * 0.06),
              ),
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
              ),
              color: Colors.grey.shade300, // Fallback color
            ),
            child: Stack(
              children: [
                // Top Left Tag
                Positioned(
                  top: height * 0.02,
                  left: width * 0.04,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.005),
                    decoration: BoxDecoration(
                      color: cyanAccent.withValues(alpha :0.8), // Slightly transparent tag
                      borderRadius: BorderRadius.circular(width * 0.5),
                    ),
                    child: Text(
                      tagText,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: width * 0.028,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
                // Top Right Custom Heart Icon
                Positioned(
                  top: height * 0.02,
                  right: width * 0.04,
                  child: FunctionableHeartIcon(width: width, colorTheme: cyanAccent),
                ),
              ],
            ),
          ),

          // ----------------- BOTTOM HALF: DETAILS -----------------
          Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title and Total Label Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.bold,
                          color: darkText,
                        ),
                      ),
                    ),
                    Text(
                      "Total",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.03,
                        color: Colors.grey,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.005),

                // Date/Time and Price Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: width * 0.035, color: darkText),
                        SizedBox(width: width * 0.015),
                        Text(
                          date,
                          style: GoogleFonts.poppins(
                            fontSize: width * 0.03,
                            color: darkText,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      price,
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.02),

                // Buttons Row
                Row(
                  children: [
                    // Main Wide Button
                    Expanded(
                      child: Container(
                        height: height * 0.055,
                        decoration: BoxDecoration(
                          color: cyanAccent,
                          borderRadius: BorderRadius.circular(width * 0.5),
                        ),
                        child: Center(
                          child: Text(
                            buttonText,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    // Circular Action Button (Share/Dots)
                    Container(
                      width: height * 0.055,
                      height: height * 0.055,
                      decoration: BoxDecoration(
                        color: cyanAccent.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        actionIcon,
                        color: Colors.white,
                        size: width * 0.05,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// -----------------------------------------------------------------
/// EXACT CUSTOM HEART ICON PROVIDED BY YOU
/// -----------------------------------------------------------------
class FunctionableHeartIcon extends StatefulWidget {
  final double width;
  final Color colorTheme;

  const FunctionableHeartIcon({
    super.key,
    required this.width,
    required this.colorTheme,
  });

  @override
  _FunctionableHeartIconState createState() => _FunctionableHeartIconState();
}

class _FunctionableHeartIconState extends State<FunctionableHeartIcon> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isLiked = !isLiked; // Toggles the heart state
        });
      },
      child: Container(
        width: widget.width * 0.1,
        height: widget.width * 0.1,
        decoration: BoxDecoration(
          color: widget.colorTheme, // Light Cyan circular background
          image: const DecorationImage(
            image: AssetImage('assets/images/heart.png'),
            fit: BoxFit.contain,
          ),
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(
            isLiked ? Icons.favorite : Icons.favorite_border,
            color: Colors.white,
            size: widget.width * 0.05,
          ),
        ),
      ),
    );
  }
}