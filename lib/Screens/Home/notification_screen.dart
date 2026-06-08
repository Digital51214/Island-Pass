import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // Custom AppBar fallback logic ke liye
import 'package:island_pass/custom_widgets/app_colors.dart';

/// --- DYNAMIC NOTIFICATION MODEL ---
class NotificationModel {
  final String title;
  final String description;
  final String timeAgo;
  final bool isNew; // Future functionality: Unread state check karne ke liye

  NotificationModel({
    required this.title,
    required this.description,
    required this.timeAgo,
    this.isNew = false,
  });
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Media Query layout components for complete screen responsiveness
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    /// --- MOCK DATA MATCHING FIGMA SCREEN ---
    final List<NotificationModel> todayNotifications = [
      NotificationModel(
        title: "Booking Confirmed",
        description: "Your sunset yacht tour at grote kinp is confirmed for tomorrow at 5:00 PM.Get ready for breathtaking views.",
        timeAgo: "2h ago",
      ),
      NotificationModel(
        title: "Price Drop",
        description: "Your sunset yacht tour at grote kinp is confirmed for tomorrow at 5:00 PM.Get ready for breathtaking views.",
        timeAgo: "5h ago",
      ),
    ];

    final List<NotificationModel> yesterdayNotifications = [
      NotificationModel(
        title: "Trip Reminder",
        description: "Don’t forget to pack your sunscreen! Your Curacao adventure begins in 48 hours.",
        timeAgo: "1d ago",
      ),
      NotificationModel(
        title: "Booking Canceled",
        description: "Your sunset yacht tour at grote kinp is confirmed for tomorrow at 5:00 PM.Get ready for breathtaking views.",
        timeAgo: "1d ago",
      ),
      NotificationModel(
        title: "Booking Reserved",
        description: "Your sunset yacht tour at grote kinp is confirmed for tomorrow at 5:00 PM.Get ready for breathtaking views.",
        timeAgo: "1d ago",
      ),
    ];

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
                "Notifications",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "See your notification history", // Kept exactly matching Figma typo element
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
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: width * 0.055), // 5.5% side-bound responsiveness
          children: [
            SizedBox(height: height * 0.01),

            /// --- TODAY'S SECTION ---
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: todayNotifications.length,
              itemBuilder: (context, index) {
                return _buildNotificationCard(
                  notification: todayNotifications[index],
                  width: width,
                  height: height,
                );
              },
            ),

            /// --- YESTERDAY'S SECTION HEADER ---
            Padding(
              padding: EdgeInsets.only(
                top: height * 0.015,
                bottom: height * 0.015,
                left: width * 0.01,
              ),
              child: Text(
                "Yesterday",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.052,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            /// --- YESTERDAY'S SECTION LIST ---
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: yesterdayNotifications.length,
              itemBuilder: (context, index) {
                // Last notification card figma mein halka sa opacity scale/fade par lag raha hai, isko handle karne ke liye opacity modifier check
                bool isLast = index == yesterdayNotifications.length - 1;
                return Opacity(
                  opacity: isLast ? 0.6 : 1.0, // Last item opacity reduction matching design template
                  child: _buildNotificationCard(
                    notification: yesterdayNotifications[index],
                    width: width,
                    height: height,
                  ),
                );
              },
            ),
            SizedBox(height: height * 0.02),
          ],
        ),
      ),
    );
  }

  /// --- PRIVATE HELPER WIDGET FOR RESPONSIVE NOTIFICATION CARD ---
  Widget _buildNotificationCard({
    required NotificationModel notification,
    required double width,
    required double height,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: height * 0.01), // Continuous standard responsive cards mapping gaps
      decoration: BoxDecoration(
        color: AppColors.grey.withValues(alpha :0.7), // Theme card body canvas fill
        borderRadius: BorderRadius.circular(22),
      ),
      clipBehavior: Clip.antiAlias, // Taake internal line decoration background clip na ho border curve par
      child: Stack(
        children: [
          // Left-accent vertical colored identity border bar
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            child: Container(
              width: 4, // Clean accent line profile
              color: AppColors.blue,
            ),
          ),

          // Main core textual data packaging container
          Padding(
            padding: EdgeInsets.fromLTRB(width * 0.055, width * 0.05, width * 0.05, width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top header line containing Title & Timestamp
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      notification.timeAgo,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF8A8A8A),
                        fontSize: width * 0.032,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.008),

                // Description copy layout bounds block
                Text(
                  notification.description,
                  style: GoogleFonts.poppins(
                    color: AppColors.black.withValues(alpha :0.9),
                    fontSize: width * 0.031, // Completely fluid font scale (~12.5px)
                    fontWeight: FontWeight.w400,
                    height: 1.35, // Proper readable line height matching visual specs
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}