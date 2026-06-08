import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/Screens/Home/detail_reservation.dart';
import 'package:island_pass/Screens/Home/notification_screen.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Exact colors from the First Screenshot (Light Theme)
  final Color bgColor = const Color(0xFFF7F5F2); // Off-white background
  final Color cyanAccent = const Color(0xFF5CE1E6); // Light Cyan theme color
  final Color darkText = const Color(0xFF1A1A1A); // Dark text
  final Color priceYellow = const Color(0xFFFFE462); // Yellow for prices

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFF6F5EE),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// -------------------------------------------
              /// 1. HEADER
              /// -------------------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: width * 0.06,
                        backgroundImage: const AssetImage("assets/images/h0.png"),
                      ),
                      SizedBox(width: width * 0.03),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Welcome Jimson",
                            style: GoogleFonts.poppins(
                              fontSize: width * 0.054,
                              fontWeight: FontWeight.w700,
                              color: darkText,
                            ),
                          ),
                          Text(
                            "Stay Tunned with Island Pass",
                            style: GoogleFonts.poppins(
                              fontSize: width * 0.030,
                              color: darkText,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: (){
                      Get.to(
                            () => NotificationScreen(),
                        duration: Duration.zero,
                        transition: Transition.noTransition,
                      );
                    },
                    child: CircleAvatar(
                      radius: width * 0.055,
                      backgroundColor: cyanAccent.withValues(alpha: 0.6),
                      child: Icon(
                        Icons.notifications,
                        color: bgColor,
                        size: width * 0.06,
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),

              /// -------------------------------------------
              /// 2. SEARCH BAR (With Dropdown like 2nd image)
              /// -------------------------------------------
              Container(
                height: height * 0.06,
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(width * 0.5),
                ),
                child: TextField(
                  textAlignVertical: TextAlignVertical.center,
                  style: GoogleFonts.poppins(fontSize: width * 0.035),
                  decoration: InputDecoration(
                    fillColor: Color(0xFFE0E0E0),
                    filled: true,
                    //border: InputBorder.none,
                    prefixIcon: Icon(Icons.search, size: width * 0.06, color: darkText),
                    suffixIcon: Icon(Icons.arrow_drop_down, color: darkText, size: width * 0.07),
                    hintText: "Find your paradise...",
                    hintStyle: GoogleFonts.poppins(color: darkText.withValues(alpha: 0.5), fontSize: width * 0.035),
                    contentPadding: EdgeInsets.zero,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(27.5),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(27.5),
                      borderSide: const BorderSide(color:Color(0xFFE0E0E0)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(27.5),
                      borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                  ),
                ),
              ),

              SizedBox(height: height * 0.03),

              /// -------------------------------------------
              /// 3. CATEGORIES
              /// -------------------------------------------
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                //physics: const BouncingScrollPhysics(),
                child: Row(
                  children: [
                    _buildCategoryItem(Icons.restaurant, "Resturants", width, height),
                    _buildCategoryItem(Icons.spa, "Wellness", width, height),
                    _buildCategoryItem(Icons.tour, "Tours", width, height),
                    _buildCategoryItem(Icons.beach_access, "Beach Clubs", width, height),
                    _buildCategoryItem(Icons.directions_run, "Activities", width, height),
                    _buildCategoryItem(Icons.sailing, "Experiences", width, height),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),

              /// -------------------------------------------
              /// 4. TRENDING NOW
              /// -------------------------------------------
              _buildSectionHeader("Trending Now", false, width),
              SizedBox(height: height * 0.015),
              SizedBox(
                height: height * 0.22,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildTrendingCard("Blue Room Snorkel", "Wesrpunt", "assets/images/h1.png", width, height),
                    _buildTrendingCard("Sunset Sailing", "Wesrpunt", "assets/images/h2.png", width, height),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),

              /// -------------------------------------------
              /// 5. QUICK CATEGORIES (Layout from 2nd Image)
              /// -------------------------------------------
              _buildSectionHeader("Quick Categories", true, width),
              SizedBox(height: height * 0.015),
              SizedBox(
                height: height * 0.32,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildQuickCategoryCard("Kenepa Grandi", "Wesrpunt", "\$120", "Private Oasis", 'assets/images/h3.png', width, height),
                    _buildQuickCategoryCard("Fort Nassau", "Wesrpunt", "\$120", "Fine Dining", 'assets/images/h4.png', width, height),
                  ],
                ),
              ),

              SizedBox(height: height * 0.015),

              /// -------------------------------------------
              /// 6. EXPLORE NEARBY GEMS (Map Card from 2nd Image)
              /// -------------------------------------------
              _buildMapExploreCard(width, height),

              SizedBox(height: height * 0.025),

              /// -------------------------------------------
              /// 7. NEARBY OFFERS (Layout from 2nd Image)
              /// -------------------------------------------
              _buildSectionHeader("Nearby Offers", false, width),
              SizedBox(height: height * 0.015),

              GestureDetector(
                onTap: (){
                  Get.to(
                        () => DetailReservationScreen(),
                    duration: Duration.zero,
                    transition: Transition.noTransition,
                  );
                },
                  child: _buildNearbyOfferCard("Kenepa Grandi", "Wesrpunt", "\$120", 'assets/images/h5.png', width, height)),
              _buildNearbyOfferCard("Saint Tropez", "Wesrpunt", "\$120", 'assets/images/h6.png', width, height),
              _buildNearbyOfferCard("Zest Beach Club", "Wesrpunt", "\$120", 'assets/images/h7.png', width, height),

              SizedBox(height: height * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  /// ------------------------------------------------------------------
  /// WIDGET BUILDERS
  /// ------------------------------------------------------------------

  Widget _buildCategoryItem(IconData icon, String title, double width, double height) {
    return Column(
      children: [
        CircleAvatar(
          radius: width * 0.06,
          backgroundColor: cyanAccent.withValues(alpha: 0.2), // Light theme accent
          child: Icon(
            icon,
            color: cyanAccent,
            size: width * 0.062,
          ),
        ),
        SizedBox(height: height * 0.008),
        SizedBox(
          width: width * 0.15,
          child: Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: width * 0.020,
              color: darkText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, bool showViewAll, double width) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: width * 0.045,
            fontWeight: FontWeight.w600,
            color: darkText,
          ),
        ),
        if (showViewAll)
          Text(
            "View All",
            style: GoogleFonts.poppins(
              color: cyanAccent, // Cyan view all matching first theme
              fontSize: width * 0.035,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }

  Widget _buildTrendingCard(String title, String location, String image, double width, double height) {
    return Container(
      width: width * 0.45,
      margin: EdgeInsets.only(right: width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.05),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(width * 0.035),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.05),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
          ),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: FunctionableHeartIcon(width: width, colorTheme: cyanAccent),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: width * 0.035,
                    ),
                  ),
                  Text(
                    location,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: width * 0.028,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickCategoryCard(String title, String location, String price, String tag, String image, double width, double height) {
    return Container(
      width: width * 0.65,
      margin: EdgeInsets.only(right: width * 0.04),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.06),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(width * 0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.06),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.75)],
          ),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: FunctionableHeartIcon(width: width, colorTheme: cyanAccent),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.005),
                    decoration: BoxDecoration(
                      color: cyanAccent, // Tag color matches 1st UI
                      borderRadius: BorderRadius.circular(width * 0.5),
                    ),
                    child: Text(
                      tag,
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: width * 0.025,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Row(
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: width * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        "From",
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: width * 0.025,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: width * 0.035, color: Colors.white70),
                      SizedBox(width: width * 0.01),
                      Text(
                        location,
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        price,
                        style: GoogleFonts.poppins(
                          color: priceYellow,
                          fontWeight: FontWeight.bold,
                          fontSize: width * 0.04,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapExploreCard(double width, double height) {
    return Container(
      height: height * 0.28,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.07),
        image: const DecorationImage(
          image: AssetImage('assets/images/map.png'),
          fit: BoxFit.cover,
        ),
        //color: Colors.grey.shade300, // Fallback if image not found
      ),
      child: Stack(
        children: [
          // Simulated Map Pins (Just for the exact UI look)
          Positioned(
            top: height * 0.03,
            left: width * 0.15,
            child: CircleAvatar(
              radius: width * 0.03,
              backgroundImage: AssetImage('assets/images/heart.png'),
              child: Icon(Icons.local_florist, size: width * 0.035, color: Colors.white),
            ),
          ),
          Positioned(
            top: height * 0.08,
            right: width * 0.3,
            child: CircleAvatar(
              radius: width * 0.03,
              backgroundImage: AssetImage('assets/images/heart.png'),
              child: Icon(Icons.location_on, size: width * 0.035, color: Colors.white),
            ),
          ),
          // Explore nearby gems Button (Using Light Cyan Theme Color)
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: EdgeInsets.only(bottom: height * 0.015),
              padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.012),
              width: width * 0.8,
              decoration: BoxDecoration(
                color: cyanAccent, // Applied First Theme color here
                borderRadius: BorderRadius.circular(width * 0.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.explore, color: Colors.white, size: width * 0.05),
                      SizedBox(width: width * 0.03),
                      Text(
                        "Explore nearby gems",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: width * 0.035,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.bgcolor),
                      borderRadius: BorderRadius.circular(width * 0.04)
                    ),
                    child: CircleAvatar(
                      radius: width * 0.04,

                      backgroundColor: Color(0xFFD7D7D7).withValues(alpha: 0.3),
                      child: Icon(Icons.arrow_forward,
                          color: Colors.white, size: width * 0.055),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyOfferCard(String title, String location, String price, String image, double width, double height) {
    return Container(
      height: height * 0.19,
      margin: EdgeInsets.only(bottom: height * 0.02),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.05),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: EdgeInsets.all(width * 0.04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.05),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.transparent, Colors.black.withValues(alpha: 0.7)],
          ),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: FunctionableHeartIcon(width: width, colorTheme: cyanAccent),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: width * 0.045,
                          ),
                        ),
                        Text(
                          location,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: width * 0.035,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    price,
                    style: GoogleFonts.poppins(
                      color: priceYellow,
                      fontWeight: FontWeight.bold,
                      fontSize: width * 0.045,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------------------------------------------
/// FUNCTIONABLE HEART ICON (Stateful Widget)
/// ------------------------------------------------------------------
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