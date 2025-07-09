import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class MyMontserratText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;
class MyMontserratText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final Color? color;
  final FontWeight? fontWeight;
  final double? height;
  final int? maxLines;
  final TextAlign? textAlign;
  final TextDecoration? textDecoration;

  const MyMontserratText({
    super.key,
    required this.text,
    this.fontSize,
    this.color,
    this.fontWeight,
    this.height,
    this.maxLines,
    this.textAlign,
    this.textDecoration,
  });

  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.montserrat(
        fontSize: fontSize ?? width * 0.065,
        fontWeight: fontWeight ?? FontWeight.w700,
        fontStyle: FontStyle.normal,
        color: color ?? AppColor.primaryColor1,
        height: height ?? (heights > 650 ? heights / 600 : heights / 600),
        decoration: textDecoration ?? TextDecoration.none,
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
  @override
  Widget build(BuildContext context) {
    final heights = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Text(
      text,
      style: GoogleFonts.montserrat(
        fontSize: fontSize ?? width * 0.065,
        fontWeight: fontWeight ?? FontWeight.w700,
        fontStyle: FontStyle.normal,
        color: color ?? AppColor.primaryColor1,
        height: height ?? (heights > 650 ? heights / 600 : heights / 600),
        decoration: textDecoration ?? TextDecoration.none,
      ),
      textAlign: textAlign ?? TextAlign.start,
      maxLines: maxLines ?? 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}

// class MyMontserratText extends StatelessWidget {
// class MyMontserratText extends StatelessWidget {
//   final String text;
//   final double? fontSize;
//   final Color? color;
//   final FontWeight? fontWeight;
//   final double? height;
//   final int? maxLines;
//   final TextAlign? textAlign;
//   final TextDecoration? textDecoration;
//   final Color? decorationColor;

//   MyMontserratText(
//   MyMontserratText(
//       {super.key,
//       required this.text,
//       this.fontSize,
//       this.color,
//       this.fontWeight,
//       this.height,
//       this.maxLines,
//       this.textAlign,
//       this.textDecoration,
//       this.decorationColor});

//   @override
//   Widget build(BuildContext context) {
//     final heights = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Text(
//       text,
//       style: GoogleFonts.montserrat(
//       style: GoogleFonts.montserrat(
//           fontSize: fontSize ?? AppSizer.fontSize13,
//           fontWeight: fontWeight ?? FontWeight.w700,
//           fontStyle: FontStyle.normal,
//           color: color ?? AppColor.primaryColor1,
//           height: height ?? (heights > 650 ? heights / 600 : heights / 600),
//           decoration: textDecoration ?? TextDecoration.none,
//           decorationColor: decorationColor,
//           decorationThickness: width * 0.008),
//       textAlign: textAlign ?? TextAlign.start,
//       maxLines: maxLines ?? 5,
//       overflow: TextOverflow.ellipsis,
//     );
//   }
// }
