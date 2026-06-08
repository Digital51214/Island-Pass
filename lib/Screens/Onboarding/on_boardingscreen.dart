import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:island_pass/Screens/Onboarding/welcome_scree.dart';
import 'package:island_pass/custom_widgets/app_buttons.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  bool isFirstTime = true;
  int currentIndex = 0;

  final List<OnboardingModel> onboardingData = [
    OnboardingModel(
      image: "assets/images/onsc1.png",
      title: "DISCOVER THE BEST\nON THE ISLAND",
      description:
      "Explore curated restaurants,beach clubs,"
          "tours, wellness spots and unforgettable"
          "island experiences.",
    ),
    OnboardingModel(
      image: "assets/images/onsc2.png",
      title: "SCAN,REDEEM AND\nENJOY ",
      description:
      "Use your Island Pass QR voucher to\nunlock the experience across the\nCuraçao effortlessly.",
    ),
    OnboardingModel(
      image: "assets/images/onsc3.png",
      title: "BOOK AN OFFER\nIN  SECONDS",
      description:
      "Reserve experiences instantly with the smooth booking,secure payments,and instant confirmations.",
    ),
  ];

  void nextPage() {
    if (currentIndex == onboardingData.length - 1) {
      Get.offAll(() => const WelcomeScreen());
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final width = mediaQuery.size.width;
    final height = mediaQuery.size.height;

    // Responsive text sizes
    final double titleSize = width * 0.07;
    final double descSize = width * 0.042;

    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        itemCount: onboardingData.length,
        onPageChanged: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        itemBuilder: (context, index) {
          final data = onboardingData[index];

          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(data.image),
                fit: BoxFit.cover,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.59),

                  Text(
                    data.title,
                    style: GoogleFonts.poppins(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                      height: 1.6, // Line height adjust karne ke liye
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    data.description,
                    style: GoogleFonts.poppins(
                      fontSize: descSize,
                      fontWeight: FontWeight.w400,
                      color: Colors.black87,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: List.generate(
                      onboardingData.length,
                          (indicatorIndex) {
                        bool isActive = currentIndex == indicatorIndex;

                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(right: 5),
                          width: isActive ? 40 : 20,
                          height: 5,
                          decoration: BoxDecoration(
                            color: isActive
                                ? AppColors.blue
                                : AppColors.blue.withValues(alpha :0.3),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      },
                    ),
                  ),

                  const Spacer(),

                  RoundButton(
                    text:  "Continue",
                    onTap: nextPage,
                  ),

                  SizedBox(height: height * 0.04),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}