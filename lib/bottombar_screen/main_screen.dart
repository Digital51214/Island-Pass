import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/Screens/Profile/profile_screen.dart';

import '../custom_widgets/app_colors.dart';
import '../Screens/Booking/booking_screen.dart';
import '../Screens/Favorite/favorite_screen.dart';
import '../Screens/Home/home_screen.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final List<Map<String, dynamic>> navItems = [
      {"icon": Icons.home_filled, "label": "Home"},
      {"icon": Icons.confirmation_number_rounded, "label": "Bookings"},
      {"icon": Icons.favorite_rounded, "label": "Favorites"},
      {"icon": Icons.person_rounded, "label": "Profile"},
    ];
    final double indicatorWidth = width * 0.13;
    return Container(
      height: height * 0.09,
      //margin: EdgeInsets.only(left: width * 0.04, right: width * 0.04, bottom: height * 0.02),
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.4),
        //borderRadius: BorderRadius.circular(width * 0.08),
      ),
      child: Stack(
        children: [
          // Indicator Position logic (4 items ke liye)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,

            left: (width / 4) * currentIndex + ((width / 4) - indicatorWidth) / 2,
            top: 0,
            child: Container(
              width: indicatorWidth,
              height: height * 0.01,
              decoration: const BoxDecoration(
                color: AppColors.blue,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(navItems.length, (index) {
              bool isSelected = currentIndex == index;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTap(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        navItems[index]["icon"],
                        color: isSelected ? AppColors.blue : Colors.white,
                        size: width * 0.065,
                      ),
                      SizedBox(height: height * 0.002),
                      Text(
                        navItems[index]["label"],
                        style: GoogleFonts.poppins(
                          color: isSelected ? AppColors.blue : Colors.white,
                          fontSize: width * 0.026,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    HomeScreen(),
    BookingScreen(),
    FavoriteScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      extendBody: true,
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}