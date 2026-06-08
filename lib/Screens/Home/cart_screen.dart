import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart'; // Custom AppBar back navigation ke liye
import 'package:island_pass/custom_widgets/app_colors.dart';
import '../../custom_widgets/app_buttons.dart'; // Aapka arrow wala button

/// --- CART ITEM DATA MODEL ---
class CartItem {
  final String id;
  final String title;
  final String location;
  final double price;
  final String imagePath;
  bool isFavorite;

  CartItem({
    required this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.imagePath,
    this.isFavorite = true, // Figma mein dono default liked hain
  });
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Constant Service Fee
  final double _serviceFee = 25.00;

  // Fully functional dynamic cart items list matching "Cart Screen.jpg"
  final List<CartItem> _cartItems = [
    CartItem(
      id: "1",
      title: "Private Yacht Luxury Stay",
      location: "Willemstad,Curacao",
      price: 850.00,
      imagePath: "assets/images/booking1.png",
    ),
    CartItem(
      id: "2",
      title: "Private Yacht Luxury Stay",
      location: "Willemstad,Curacao",
      price: 850.00,
      imagePath: "assets/images/booking1.png",
    ),
  ];

  /// --- LOGIC: CALCULATE SUBTOTAL ---
  double get _subtotal {
    return _cartItems.fold(0, (sum, item) => sum + item.price);
  }

  /// --- LOGIC: CALCULATE TOTAL ---
  double get _total {
    if (_cartItems.isEmpty) return 0.0;
    return _subtotal + _serviceFee;
  }

  @override
  Widget build(BuildContext context) {
    // 100% Responsiveness parameters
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
                "Cart",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.057,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.004),
              Text(
                "Continue to checkout expereinces", // Figma exact spelling matching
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
        child: _cartItems.isEmpty
            ? Center(
          child: Text(
            "Your cart is empty",
            style: GoogleFonts.poppins(fontSize: width * 0.045, color: Colors.grey),
          ),
        )
            : SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.055),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.01),

              /// --- 1. CART ITEMS LIST ---
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _cartItems.length,
                itemBuilder: (context, index) {
                  final item = _cartItems[index];
                  return _buildCartCard(item, width, height);
                },
              ),

              SizedBox(height: height * 0.01),

              /// --- 2. ORDER SUMMARY SECTION ---
              Text(
                "Order Summary",
                style: GoogleFonts.poppins(
                  color: AppColors.black,
                  fontSize: width * 0.048,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: height * 0.02),

              // Subtotal Row
              _buildSummaryRow("Subtotal", "\$${_subtotal.toStringAsFixed(2)}", width, isBold: false),
              SizedBox(height: height * 0.015),

              // Service Fee Row
              _buildSummaryRow("Service Fee", "\$${_serviceFee.toStringAsFixed(2)}", width, isBold: false),
              SizedBox(height: height * 0.02),

              // Middle Separator Line
              Divider(color: AppColors.lightwhite, height: 1, thickness: 1),
              SizedBox(height: height * 0.02),

              // Total Row
              _buildSummaryRow("Total", "\$${_total.toStringAsFixed(2)}", width, isBold: true),

              SizedBox(height: height * 0.04),

              /// --- 3. CHECKOUT BUTTON (Aapki RoundButton Class) ---
              RoundButton(
                text: "Continue to Checkout",
                onTap: () {
                  debugPrint("Navigating to Checkout with Total: \$$_total");
                },
              ),
              SizedBox(height: height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  /// --- WIDGET HELPER: CART ITEM CARD ---
  Widget _buildCartCard(CartItem item, double width, double height) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: height * 0.025),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha :0.03),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section with floating Price Tag and Heart/Fav button
          Stack(
            children: [
              Container(
                height: height * 0.22,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                  image: DecorationImage(
                    image: AssetImage(item.imagePath),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Floating Price Tag ($850)
              Positioned(
                top: height * 0.02,
                left: width * 0.04,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: height * 0.006),
                  decoration: BoxDecoration(
                    color: AppColors.blue.withValues(alpha :0.85),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "\$${item.price.toInt()}",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              // Floating Favorite Circle Icon
              Positioned(
                top: height * 0.02,
                right: width * 0.04,
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      item.isFavorite = !item.isFavorite;
                    });
                  },
                  child: Container(
                    width: width * 0.1,
                    height: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      //color: AppColors.blue.withValues(alpha :0.6),
                      image:  DecorationImage(
                        image: AssetImage('assets/images/heart.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Icon(
                      item.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: Colors.white,
                      size: width * 0.05,
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Content Section (Title, Location & Delete Action)
          Padding(
            padding: EdgeInsets.all(width * 0.05),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: GoogleFonts.poppins(
                          color: AppColors.black,
                          fontSize: width * 0.042,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: height * 0.006),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: Colors.grey, size: width * 0.04),
                          const SizedBox(width: 4),
                          Text(
                            item.location,
                            style: GoogleFonts.poppins(
                              color: Colors.grey,
                              fontSize: width * 0.032,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Red Trash Delete Button (Fully Functional)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _cartItems.removeWhere((element) => element.id == item.id);
                    });
                    debugPrint("Item removed. New Subtotal: \$$_subtotal");
                  },
                  child: Container(
                    width: width * 0.1,
                    height: width * 0.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFFFD6D6), // Light red pastel accent background
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.delete_outline_rounded,
                        color: Color(0xFFE53935), // Dark red delete color
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// --- WIDGET HELPER: SUMMARY ROW DATA ---
  Widget _buildSummaryRow(String label, String value, double width, {required bool isBold}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.poppins(
            color: AppColors.black,
            fontSize: isBold ? width * 0.038 : width * 0.035,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.poppins(
            color: AppColors.black,
            fontSize: isBold ? width * 0.038 : width * 0.035,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}