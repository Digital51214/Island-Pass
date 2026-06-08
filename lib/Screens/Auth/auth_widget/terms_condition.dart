import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    const Color pageBgColor = Color(0xFFF9F9F6);

    return Scaffold(
      backgroundColor: pageBgColor,
      appBar: _buildCustomAppBar(width, height, "Terms & Condition", "Understand the rules for using our platform"),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06, vertical: height * 0.01),
        child: RichText(
          text: TextSpan(
            style: GoogleFonts.poppins(color: Colors.black87, fontSize: width * 0.034, height: 1.6),
            children: const [
              TextSpan(text: "Welcome to Island Pass. By accessing or using the Island Pass mobile application, website, or services, you agree to comply with and be bound by the following Terms & Conditions. Please read them carefully before using the platform.\n\n"),
              TextSpan(text: "1. About Island Pass\n\n", style: TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(text: "Island Pass is a curated discovery and booking platform that allows users to browse, book, purchase, and redeem local experiences, activities, wellness services, restaurants, tours, beach clubs, and other experiences in Curaçao.\n\n"),
              TextSpan(text: "2. User Accounts\n\n", style: TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(text: "Users may create an account to access platform features such as booking history, favorites, notifications, and voucher management. Certain purchases may also be completed through guest checkout without creating an account. Users are responsible for maintaining the confidentiality of their account information and for all activities that occur under their account.\n\n"),
              TextSpan(text: "3. Bookings & Payments\n\n", style: TextStyle(fontWeight: FontWeight.bold)),
              TextSpan(text: "All bookings made through Island Pass are subject to availability and confirmation by the participating merchant or service provider."),
            ],
          ),
        ),
      ),
    );
  }
}
PreferredSizeWidget _buildCustomAppBar(double width, double height, String title, String subtitle) {
  return AppBar(
    backgroundColor: const Color(0xFFF9F9F6),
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
              color: const Color(0xFF5CE1E6).withValues(alpha :0.6),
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
          Text(title, style: GoogleFonts.poppins(color: Colors.black,
              fontSize: width * 0.057, fontWeight: FontWeight.w700)),
          SizedBox(height: height * 0.004),
          Text(subtitle, style: GoogleFonts.poppins(color: Colors.black,
              fontSize: width * 0.032, fontWeight: FontWeight.w400)),
        ],
      ),
    ),
  );
}