import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  // UI Theme Colors matching the Screenshot
  final Color bgColor = const Color(0xFFF7F5F2); // Off-white background
  final Color cyanAccent = const Color(0xFF5CE1E6); // Bright Cyan Theme color
  final Color darkText = const Color(0xFF1A1A1A);
  final Color priceYellow = const Color(0xFFE2C86D); // Yellow text color for price

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Color(0xFFF6F5EE),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),

              /// -----------------------------------
              /// HEADER SECTION
              /// -----------------------------------
              Text(
                "Your Collection",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.058,
                  fontWeight: FontWeight.bold,
                  color: darkText,
                ),
              ),
              // SizedBox(height: height * 0.003),
              Text(
                "Explore your saved gems",
                style: GoogleFonts.poppins(
                  fontSize: width * 0.032,
                  fontWeight: FontWeight.w500,
                  color: darkText,
                ),
              ),

              SizedBox(height: height * 0.03),

              /// -----------------------------------
              /// SAVED GEMS & FILTER ROW
              /// -----------------------------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Saved Gems",
                    style: GoogleFonts.poppins(
                      fontSize: width * 0.045,
                      fontWeight: FontWeight.w600,
                      color: darkText,
                    ),
                  ),

                  // Functional Filter Button
                  GestureDetector(
                    onTap: () {
                      // Handle filter action here
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.008,
                      ),
                      decoration: BoxDecoration(
                        color: cyanAccent.withValues(alpha :0.7),
                        borderRadius: BorderRadius.circular(width * 0.5),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.tune, // Filter icon
                            size: width * 0.04,
                            color: Colors.white,
                          ),
                          SizedBox(width: width * 0.015),
                          Text(
                            "Filter",
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: width * 0.033,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.02),

              /// -----------------------------------
              /// FAVORITES LIST VIEW
              /// -----------------------------------
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: EdgeInsets.only(bottom: height * 0.02),
                  children: [
                    _buildFavoriteCard(
                      imagePath: "assets/images/favorite1.png",
                      tagText: "Luxury Escape",
                      title: "Kenepa Grandi Cave",
                      location: "Wesrpunt",
                      priceRate: "\$120 / day",
                      buttonText: "Book Now",
                      width: width,
                      height: height,
                    ),
                    _buildFavoriteCard(
                      imagePath: "assets/images/favorite2.png",
                      tagText: "Luxury Escape",
                      title: "Iskand Experience",
                      location: "Wesrpunt",
                      priceRate: "\$120 / person",
                      buttonText: "Reserve",
                      width: width,
                      height: height,
                    ),
                    _buildFavoriteCard(
                      imagePath: "assets/images/favorite3.png",
                      tagText: "Luxury Escape",
                      title: "Historic Punda Restaurant",
                      location: "Wesrpunt",
                      priceRate: "\$120 / pass",
                      buttonText: "Book Now",
                      width: width,
                      height: height,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// -----------------------------------------------------------------
  /// REUSABLE FULL-IMAGE FAVORITE CARD COMPONENT
  /// -----------------------------------------------------------------
  Widget _buildFavoriteCard({
    required String imagePath,
    required String tagText,
    required String title,
    required String location,
    required String priceRate,
    required String buttonText,
    required double width,
    required double height,
  }) {
    // Splitting price rate to style "$120" differently from "/ day"
    List<String> priceParts = priceRate.split(" ");
    String mainPrice = priceParts[0];
    String rateUnit = priceParts.sublist(1).join(" ");

    return Container(
      margin: EdgeInsets.only(bottom: height * 0.015),
      height: height * 0.37, // Matches the screenshot proportion
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.07),
        color: Colors.white,
        // EXACT SHADOW CONFIGURATION: Blur 4, Spread 0, Offset 0, 0
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha :0.15),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      // Using ClipRRect to prevent the background image/gradient from overflowing rounded corners
      child: ClipRRect(
        borderRadius: BorderRadius.circular(width * 0.07),
        child: Stack(
          children: [
            // 1. Background Image
            Positioned.fill(
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: Colors.grey.shade300); // Fallback color if asset missing
                },
              ),
            ),

            // // 2. Bottom Smooth Dark Gradient (Ensures white text readability)
            // Positioned.fill(
            //   child: Container(
            //     decoration: BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.topCenter,
            //         end: Alignment.bottomCenter,
            //         colors: [
            //           Colors.transparent,
            //           Colors.black.withValues(alpha :0.1),
            //           Colors.black.withValues(alpha :0.7),
            //         ],
            //         stops: const [0.4, 0.6, 1.0],
            //       ),
            //     ),
            //   ),
            // ),

            // 3. Top Elements (Tag & Heart Button)
            Padding(
              padding: EdgeInsets.only(
                left: width * 0.75,
                top: height * 0.02,
                right: width * 0.03,
                // bottom: height * 0.03,
              ),
              child: FunctionableHeartIcon(
                width: width,
                colorTheme: cyanAccent,
              ),
            ),

            // 4. Bottom Elements (Title, Location, Price & Booking Button)
            Positioned(
              left: width * 0.03,
              right: width * 0.03,
              bottom: height * 0.03,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Left Column: Text Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Luxury Escape Tag
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03,
                            vertical: height * 0.005,
                          ),
                          decoration: BoxDecoration(
                            color: cyanAccent.withValues(alpha :0.65),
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
                        SizedBox(height: height * 0.008),
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: width * 0.048,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: height * 0.002),

                        // Location Row
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_outlined,
                              size: width * 0.035,
                              color: Colors.white.withValues(alpha :0.8),
                            ),
                            SizedBox(width: width * 0.01),
                            Text(
                              location,
                              style: GoogleFonts.poppins(
                                color: Colors.white.withValues(alpha :0.8),
                                fontSize: width * 0.032,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: height * 0.005),

                        // Styled Price Row ($120 in Yellow, rate scale in White)
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "$mainPrice ",
                                style: GoogleFonts.poppins(
                                  color: priceYellow,
                                  fontSize: width * 0.04,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: rateUnit,
                                style: GoogleFonts.poppins(
                                  color: priceYellow,
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: width * 0.02),

                  // Right Element: Action Button
                  GestureDetector(
                    onTap: () {
                      // Action for book/reserve
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.07,
                        vertical: height * 0.015,
                      ),
                      decoration: BoxDecoration(
                        color: cyanAccent,
                        borderRadius: BorderRadius.circular(width * 0.5),
                      ),
                      child: Center(
                        child: Text(
                          buttonText,
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: width * 0.031,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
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