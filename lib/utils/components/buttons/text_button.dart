import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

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
  final IconData? iconData;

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
    this.iconData,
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconData != null
                ? Row(
                  children: [
                    Icon(iconData, color: textColor),
                    SizedBox(width: width * .05),
                  ],
                )
                : const SizedBox.shrink(),
            Text(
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
          ],
        ),
      ),
    );
  }
}

class ReusableButton2 extends StatelessWidget {
  final Function()? onTap;
  final double height;
  final double width;
  final String text;
  final Color textColor;
  final double borderRadius;
  final TextStyle? textStyle;
  final bool isEnable;
  final Widget? iconImage;
  final double? fontSize;
  final FontWeight? fontWeight;
  const ReusableButton2({
    super.key,
    required this.onTap,
    required this.height,
    required this.width,
    required this.text,
    required this.textColor,
    this.borderRadius = 50.0,
    this.textStyle,
    required this.isEnable,
    this.iconImage,
    this.fontSize,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: isEnable ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: isEnable ? AppColor.greenText : AppColor.textfieldColor,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconImage ?? SizedBox.shrink(),
            Text(
              text,
              style:
                  textStyle ??
                  GoogleFonts.montserrat(
                    color: textColor,
                    fontWeight: fontWeight ?? FontWeight.w600,
                    fontSize: fontSize ?? mq.width * .038,
                  ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
