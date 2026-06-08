import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:island_pass/custom_widgets/app_colors.dart';

class RoundButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const RoundButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(100),
          color: AppColors.blue
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// TEXT
            Expanded(
              child: Center(
                child: Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            /// RIGHT ARROW CIRCLE
            Container(
              height: 34,
              width: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFD7D7D7).withValues(alpha: 0.3),
                border: Border.all(
                  color: AppColors.bgcolor,
                  width: 1,
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const AppButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColors.blue
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// TEXT
            Expanded(
              child: Center(
                child: Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            /// RIGHT ARROW CIRCLE

          ],
        ),
      ),
    );
  }
}
class OnButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const OnButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColors.blue.withValues(alpha :0.2),
          border: Border.all(width: 1,color: AppColors.bluetez.withValues(alpha :0))
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// TEXT
            Expanded(
              child: Center(
                child: Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.blue,
                  ),
                ),
              ),
            ),

            /// RIGHT ARROW CIRCLE

          ],
        ),
      ),
    );
  }
}
class EmailTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final double width;
  final double height;

  const EmailTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.width = 335,
    this.height = 45,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Center(
        child: TextFormField(
          controller: controller,
          cursorColor: AppColors.blue,
          keyboardType: TextInputType.emailAddress, // Email keyboard
          style: const TextStyle(color: Colors.black), // Typed text color
          decoration: InputDecoration(
            fillColor: Color(0xFFE0E0E0),
            filled: true,
            hintText: hintText,
            hintStyle: GoogleFonts.manrope(
              color: Color(0xFF575757),
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),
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
    );
  }
}

class PasswordTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController? controller;

  final double height;
  final int maxLength;

  const PasswordTextField({
    super.key,
    required this.hintText,
    this.controller,

    this.height = 45,
    this.maxLength = 8,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = true; // default password hidden
  }

  @override
  Widget build(BuildContext context) {
    return Container(

      height: 45,
      decoration: BoxDecoration(
        //color: const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: TextFormField(
          cursorColor: AppColors.blue,
          controller: widget.controller,
          style: GoogleFonts.poppins(
            color: const Color(0xFF575757),
            fontSize: 11,
            fontWeight: FontWeight.w400,
          ),
          obscureText: _obscure,
          maxLength: widget.maxLength,
          inputFormatters: [
            LengthLimitingTextInputFormatter(widget.maxLength),
          ],
          decoration: InputDecoration(
            fillColor: Color(0xFFE0E0E0),
            filled: true,
            counterText: "",

            hintText: widget.hintText,
            hintStyle: GoogleFonts.poppins(
              color: const Color(0xFF575757),
              fontSize: 11,
              fontWeight: FontWeight.w400,
            ),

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
            // 👁️ visibility icon stays
            suffixIcon: IconButton(
              icon: Icon(
                _obscure ? Icons.visibility : Icons.visibility_off,
                color: AppColors.black,size: 20,
              ),
              onPressed: () {
                setState(() {
                  _obscure = !_obscure;
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}