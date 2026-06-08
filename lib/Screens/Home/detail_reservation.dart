import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // Back navigation flow ke liye
import 'package:island_pass/Screens/Home/cart_screen.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

class DetailReservationScreen extends StatefulWidget {
  const DetailReservationScreen({super.key});

  @override
  State<DetailReservationScreen> createState() => _DetailReservationScreenState();
}

class _DetailReservationScreenState extends State<DetailReservationScreen> {
  bool _isFavorite = false;
  int _guestCount = 8;
  final int _maxGuests = 8;
  String _selectedDuration = "8 Hours...";

  // Amenities State
  final List<String> _amenities = [
    "Starlink Wifi",
    "Private valet",
    "Private Cheif",
    "Sunset View",
    "Climate Control"
  ];

  final List<String> _selectedAmenities = [
    "Starlink Wifi",
    "Private valet",
    "Private Cheif",
    "Sunset View",
    "Climate Control"
  ];

  // --- FULLY FUNCTIONAL CALENDAR STATE ---
  DateTime _focusedMonth = DateTime(2025, 10, 1); // Default focused month
  final List<DateTime> _selectedDates = [
    DateTime(2025, 10, 9),
    DateTime(2025, 10, 10),
    DateTime(2025, 10, 11),
  ];

  // Helper method to check if two dates are same (ignoring time)
  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  // Month Names for Display
  String _getMonthName(int month) {
    const List<String> monthNames = [
      "January", "February", "March", "April", "May", "June",
      "July", "August", "September", "October", "November", "December"
    ];
    return monthNames[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.bgcolor,
      body: Stack(
        children: [
          /// --- MAIN SCROLLABLE CONTENT BODY ---
          Positioned.fill(
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 1. HERO IMAGE BANNER & BUTTONS & FLOATING VILLA BOX
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Image Banner
                      Container(
                        height: height * 0.40,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
                          image: DecorationImage(
                            image: AssetImage('assets/images/h4.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      // --- TOP HEADER ACTIONS BAR (Ab Scrollable hai Image ke sath) ---
                      Positioned(
                        top: MediaQuery.of(context).padding.top + height * 0.015,
                        left: width * 0.055,
                        right: width * 0.055,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            GestureDetector(
                              onTap: () => Get.back(),
                              child: CircleAvatar(
                                radius: width * 0.055,
                                backgroundImage: AssetImage('assets/images/heart.png'),
                                //backgroundColor: AppColors.blue.withValues(alpha :0.6),
                                child: const Icon(Icons.arrow_back, color: Colors.white),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() => _isFavorite = !_isFavorite);
                              },
                              child: CircleAvatar(
                                radius: width * 0.055,
                                // backgroundColor: AppColors.blue.withValues(alpha :0.6),
                                backgroundImage: AssetImage('assets/images/heart.png'),
                                child: Icon(
                                  _isFavorite ? Icons.favorite : Icons.favorite_border_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Floating Box
                      Positioned(
                        bottom: -height * 0.04,
                        left: width * 0.055,
                        right: width * 0.055,
                        child: Container(
                          padding: EdgeInsets.all(width * 0.04),
                          decoration: BoxDecoration(
                            //color: Colors.white.withValues(alpha :0.92),
                            image:  DecorationImage(
                              image: AssetImage('assets/images/detail_reservation.png'),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(color: Colors.white.withValues(alpha :0.5)),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha :0.06),
                                blurRadius: 15,
                                offset: const Offset(0, 8),
                              )
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      "Fort Nasau Villa",
                                      style: GoogleFonts.poppins(
                                        color: AppColors.black,
                                        fontSize: width * 0.048,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    SizedBox(height: height * 0.004),
                                    Row(
                                      children: [
                                        Icon(Icons.location_on_rounded,
                                            color: AppColors.black, size: width * 0.04),
                                        const SizedBox(width: 4),
                                        Text(
                                          "Jan Thiel, Curacao",
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey[700],
                                            fontSize: width * 0.034,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "\$120",
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFFFFE462),
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  SizedBox(height: height * 0.002),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: AppColors.blue.withValues(alpha :0.7),
                                      borderRadius: BorderRadius.circular(100),
                                    ),
                                    child: Text(
                                      "Per session",
                                      style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: width * 0.024,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: height * 0.07),

                  /// EXPERIENCE SECTION
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Experience",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: width * 0.048,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: height * 0.008),
                        Text(
                          "Fort Nasau offers an unparalleled escape into the caribbean serenity.Perched atop the limestone cliffs of jan Thiel thios architectural masterpiece blends minimalist design with the organic beauty of the tropical landscape.Enjoy private beach access,a chef-curated kitchen,and 360-degree views of the vibrant ocean sunset.",
                          style: GoogleFonts.poppins(
                            color: AppColors.black.withValues(alpha :0.75),
                            fontSize: width * 0.034,
                            fontWeight: FontWeight.w400,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.03),

                  /// AMENITIES SECTION
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Included Amenities",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: width * 0.048,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: height * 0.015),
                        Wrap(
                          spacing: width * 0.02,
                          runSpacing: height * 0.01,
                          children: _amenities.map((item) => _buildInteractiveAmenityChip(item, width)).toList(),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.035),

                  /// REAL FUNCTIONAL CALENDAR
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Container(
                      padding: EdgeInsets.all(width * 0.04),
                      decoration: BoxDecoration(
                        color: AppColors.grey.withValues(alpha :0.6),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Column(
                        children: [
                          // Month Navigation Header
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.008),
                            decoration: BoxDecoration(
                              color: AppColors.blue.withValues(alpha :0.25),
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // Previous Month Button
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    child: Icon(Icons.arrow_back_ios_new_rounded, size: 14, color: AppColors.blue),
                                  ),
                                ),
                                // Current Month Display
                                Text(
                                  "${_getMonthName(_focusedMonth.month)} ${_focusedMonth.year}",
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    fontSize: width * 0.036,
                                  ),
                                ),
                                // Next Month Button
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
                                    });
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.all(4),
                                    child: Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.blue),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: height * 0.015),
                          _buildCalendarDaysHeader(width),
                          SizedBox(height: height * 0.01),
                          // Dynamic Grid generated based on _focusedMonth
                          _buildInteractiveCalendarGrid(width, height),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  /// NUMBER OF GUESTS
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Container(
                      padding: EdgeInsets.all(width * 0.04),
                      decoration: BoxDecoration(
                        color: AppColors.grey.withValues(alpha :0.6),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.people_alt_outlined, color: AppColors.black, size: width * 0.055),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Number of guests",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w700, fontSize: width * 0.038, color: AppColors.black),
                                  ),
                                  Text(
                                    "maximum 8 per reservation",
                                    style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w400, fontSize: width * 0.028, color: Colors.grey[700]),
                                  ),
                                ],
                              )
                            ],
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  if (_guestCount > 1) {
                                    setState(() => _guestCount--);
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 14,
                                  backgroundColor: AppColors.blue.withValues(alpha :0.3),
                                  child: const Icon(Icons.remove, size: 14, color: AppColors.black),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: width * 0.03),
                                child: Text(
                                  "0$_guestCount",
                                  style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: width * 0.038),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  if (_guestCount < _maxGuests) {
                                    setState(() => _guestCount++);
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 14,
                                  backgroundColor: AppColors.blue.withValues(alpha :0.3),
                                  child: const Icon(Icons.add, size: 14, color: AppColors.black),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: height * 0.025),

                  /// DURATION PICKER
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "How long would you like to book?",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: width * 0.038,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        Container(
                          width: double.infinity,
                          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
                          decoration: BoxDecoration(
                            color: AppColors.grey.withValues(alpha :0.6),
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              value: _selectedDuration,
                              icon: const Icon(Icons.arrow_drop_down, color: AppColors.black),
                              style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: width * 0.035),
                              items: <String>['8 Hours...', '12 Hours...', '1 Day', '2 Days'].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                              onChanged: (newValue) {
                                setState(() {
                                  _selectedDuration = newValue!;
                                });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.035),

                  /// LOCATION MAP
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.055),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Location",
                          style: GoogleFonts.poppins(
                            color: AppColors.black,
                            fontSize: width * 0.046,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: height * 0.015),
                        Container(
                          height: height * 0.29,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/map1.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                          child: Stack(
                            children: [
                              Center(
                                child: CircleAvatar(
                                  radius: width * 0.05,
                                  backgroundImage: AssetImage('assets/images/heart.png'),
                                  child: Icon(Icons.location_on, size: width * 0.06, color: Colors.white),
                                ),
                              ),
                              Positioned(
                                bottom: 12,
                                left: 12,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.blue.withValues(alpha :0.85),
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.directions_outlined, size: 14, color: Colors.white),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Get directions",
                                        style: GoogleFonts.poppins(color: Colors.white, fontSize: width * 0.026, fontWeight: FontWeight.w500),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.16),
                ],
              ),
            ),
          ),

          /// --- DYNAMIC FIXED BOTTOM PRICING SHEET BAR ---
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.fromLTRB(width * 0.055, height * 0.02, width * 0.055, height * 0.03),
              decoration: BoxDecoration(
                color: const Color(0xFFE4F3F5),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha :0.05), blurRadius: 10, offset: const Offset(0, -4))
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Total for $_guestCount guests",
                          style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: width * 0.032, fontWeight: FontWeight.w400),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          "\$1,250/ day",
                          style: GoogleFonts.poppins(color: AppColors.black, fontSize: width * 0.048, fontWeight: FontWeight.w700),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.to(
                              () => CartScreen(),
                          duration: Duration.zero,
                          transition: Transition.noTransition,
                        );
                        debugPrint("Booking Initialized for $_guestCount Guests at Fort Nasau!");
                      },
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          color: AppColors.blue,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Book Fort Nasau",
                              style: GoogleFonts.poppins(color: Colors.white, fontSize: width * 0.034, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.arrow_forward, color: Colors.white, size: 16),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  /// --- AMENITY CHIP WIDGET ---
  Widget _buildInteractiveAmenityChip(String label, double width) {
    bool isSelected = _selectedAmenities.contains(label);

    return GestureDetector(
      onTap: () {
        setState(() {
          if (isSelected) {
            _selectedAmenities.remove(label);
          } else {
            _selectedAmenities.add(label);
          }
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue.withValues(alpha :0.65) : AppColors.blue.withValues(alpha :0.15),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.blue.withValues(alpha :0.3),
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: isSelected ? Colors.white : AppColors.black.withValues(alpha :0.7),
            fontSize: width * 0.032,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  /// --- CALENDAR DAY HEADER ---
  Widget _buildCalendarDaysHeader(double width) {
    final List<String> days = ["MON", "TUE", "WED", "THU", "FRI", "SAT", "SUN"];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: days.map((d) => SizedBox(
        width: width * 0.1,
        child: Center(
          child: Text(
            d,
            style: GoogleFonts.poppins(fontSize: width * 0.026, fontWeight: FontWeight.w600, color: Colors.grey[700]),
          ),
        ),
      )).toList(),
    );
  }

  /// --- REAL CALENDAR ENGINE (Using DateTime logic) ---
  Widget _buildInteractiveCalendarGrid(double width, double height) {
    // Determine the first day of the currently focused month
    DateTime firstDayOfMonth = DateTime(_focusedMonth.year, _focusedMonth.month, 1);

    // Find what weekday the 1st falls on (1 = Monday ... 7 = Sunday)
    int firstWeekday = firstDayOfMonth.weekday;

    // Calculate the start date of the grid (might fall into the previous month)
    DateTime currentDate = firstDayOfMonth.subtract(Duration(days: firstWeekday - 1));

    // Generate Calendar Rows dynamically (usually 5 or 6 rows needed)
    List<List<DateTime>> calendarWeeks = [];
    while (true) {
      List<DateTime> week = [];
      for (int i = 0; i < 7; i++) {
        week.add(currentDate);
        currentDate = currentDate.add(const Duration(days: 1));
      }
      calendarWeeks.add(week);

      // Stop adding weeks if the next week fully belongs to the next month
      if (currentDate.month != _focusedMonth.month && currentDate.isAfter(firstDayOfMonth)) {
        break;
      }
    }

    // Build the grid UI
    return Column(
      children: calendarWeeks.map((week) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: height * 0.006),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: week.map((dayDate) {

              // Check if the date is not part of the active focused month
              bool isOverflowDay = dayDate.month != _focusedMonth.month;

              // Check if date is in selected list
              bool isSelected = _selectedDates.any((d) => _isSameDay(d, dayDate)) && !isOverflowDay;

              return GestureDetector(
                onTap: isOverflowDay ? null : () {
                  setState(() {
                    if (isSelected) {
                      _selectedDates.removeWhere((d) => _isSameDay(d, dayDate));
                    } else {
                      _selectedDates.add(dayDate);
                    }
                  });
                },
                child: Container(
                  width: width * 0.09,
                  height: width * 0.09,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.blue.withValues(alpha :0.6) : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      "${dayDate.day}",
                      style: GoogleFonts.poppins(
                        fontSize: width * 0.034,
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                        color: isOverflowDay
                            ? Colors.grey[400] // Grey out next/prev month days
                            : (isSelected ? Colors.white : AppColors.black),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}