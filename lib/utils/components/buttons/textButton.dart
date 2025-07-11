import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReusableButton extends StatelessWidget {
  final VoidCallback onTap; // Function to execute when tapped
  final double height; // Button height
  final double width; // Button width
  final String text; // Button text
  final Color backgroundColor; // Background color
  final Color textColor; // Text color
  final double borderRadius; // Border radius
  final TextStyle? textStyle; // Optional text style
  final BorderSide? borderSide; // Optional border style

  const ReusableButton({
    super.key,
    required this.onTap,
    required this.height,
    required this.width,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius = 50.0,
    this.textStyle,
    this.borderSide,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: backgroundColor,
          border:
              borderSide != null
                  ? Border.fromBorderSide(borderSide!)
                  : Border.all(color: backgroundColor, width: 1),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Text(
          text,
          style:
              textStyle ??
              GoogleFonts.montserrat(
                color: textColor,
                fontWeight: FontWeight.w600,
                fontSize: 16.0,
              ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}


