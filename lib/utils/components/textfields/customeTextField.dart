import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import '../../constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextStyle? textStyle;
  final Color? hintTextColor;
  final Color? fillColor;
  final int? maxLines;
  final int? maxLength;
  final double? textFieldHeight;
  final FocusNode? focusNode;
  final Function(String)? onChange;
  final Function(String)? onSubmit;
  final TextInputType? keyboardType;
  final bool? typingEnabled;
  final bool? isPassword;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? labalText;
  final String? Function(String?)? validator;
  final bool isNotesField; // **NEW: Determines if this is the Notes Field**
  final VoidCallback? onTap;
  final String? Function(String?)? validation;
  final FontWeight? labalFontWeight;
  final double? borderRadius;
  final Color? textFieldColor;
  final Color? cursorColor;
  final double? cursorHeight;
  final FontWeight? hintWeight;
  final double? cursorWidth;

  const CustomTextField({
    super.key,
    this.validation,
    this.controller,
    required this.hintText,
    this.onChange,
    this.textFieldHeight,
    this.fillColor,
    this.focusNode,
    this.onSubmit,
    this.maxLines,
    this.maxLength,
    this.hintTextColor,
    this.keyboardType,
    this.typingEnabled,
    this.textStyle,
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.isNotesField = false,
    this.onTap,
    this.labalText,
    this.labalFontWeight,
    this.borderRadius,
    this.cursorColor,
    this.textFieldColor,
    this.cursorHeight,
    this.hintWeight,
    this.cursorWidth,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        labalText != null
            ? MyMontserratText(
              text: labalText ?? '',
              fontSize: width * .033,
              fontWeight: labalFontWeight ?? FontWeight.normal,
              color: AppColor.shelterBlack,
            )
            : SizedBox.shrink(),
        SizedBox(height: height * .01),
        SizedBox(
          height: isNotesField ? null : textFieldHeight ?? height * 0.08,
          child: TextFormField(
            onTap: onTap,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            enabled: typingEnabled ?? true,
            keyboardType: keyboardType,
            maxLength: maxLength,
            onChanged: onChange,
            controller: controller,
            cursorHeight: cursorHeight,
            cursorWidth: cursorWidth ?? 2.0,
            cursorColor: cursorColor ?? Colors.green,
            maxLines: isNotesField ? null : maxLines ?? 1, // Expands for Notes
            minLines: isNotesField ? 3 : 1, // Notes start with 3 lines
            obscureText: isPassword ?? false,
            validator: validator,
            style:
                textStyle ??
                GoogleFonts.montserrat(
                  color: Colors.black,
                  fontSize: width * 0.045,
                  fontWeight: FontWeight.w500,
                ),
            decoration: InputDecoration(
              prefixIcon:
                  prefixIcon != null
                      ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                        child: prefixIcon,
                      )
                      : null,
              suffixIcon:
                  suffixIcon != null
                      ? Padding(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                        child: suffixIcon,
                      )
                      : null,
              hintText: hintText,
              hintStyle: GoogleFonts.montserrat(
                color: hintTextColor ?? AppColor.textGreyColor,
                fontSize: width * 0.032,
                fontWeight: hintWeight ?? FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: height * 0.013,
                horizontal: width * 0.04,
              ),
              fillColor: fillColor ?? Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(
                  color: textFieldColor ?? AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(color: Colors.red, width: width * 0.004),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.04,
                ),
                borderSide: BorderSide(color: Colors.red, width: width * 0.004),
              ),
            ),
          ),
        ),
        // ],
        // return SizedBox(
        //   height:
        //       isNotesField
        //           ? null
        //           : textFieldHeight ?? height * 0.08, // Dynamic height for Notes
        //   child: TextFormField(
        //     onTap: onTap,
        //     onTapOutside: (event) => FocusScope.of(context).unfocus(),
        //     enabled: typingEnabled ?? true,
        //     keyboardType: keyboardType,
        //     maxLength: maxLength,
        //     onChanged: onChange,
        //     controller: controller,
        //     cursorColor: Colors.green,
        //     maxLines: isNotesField ? null : maxLines ?? 1, // Expands for Notes
        //     minLines: isNotesField ? 3 : 1, // Notes start with 3 lines
        //     obscureText: isPassword ?? false,
        //     validator: validator,
        //     style:
        //         textStyle ??
        //         GoogleFonts.montserrat(
        //           color: Colors.black,
        //           fontSize: width * 0.045,
        //           fontWeight: FontWeight.w500,
        //         ),
        //     decoration: InputDecoration(
        //       prefixIcon:
        //           prefixIcon != null
        //               ? Padding(
        //                 padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        //                 child: prefixIcon,
        //               )
        //               : null,
        //       suffixIcon:
        //           suffixIcon != null
        //               ? Padding(
        //                 padding: EdgeInsets.symmetric(horizontal: width * 0.02),
        //                 child: suffixIcon,
        //               )
        //               : null,
        //       hintText: hintText,
        //       hintStyle: GoogleFonts.montserrat(
        //         color: hintTextColor ?? AppColor.textGreyColor,
        //         fontSize: width * 0.04,
        //         fontWeight: FontWeight.w400,
        //       ),
        //       contentPadding: EdgeInsets.symmetric(
        //         vertical: height * 0.014,
        //         horizontal: width * 0.04,
        //       ),
        //       fillColor: fillColor ?? Colors.white,
        //       filled: true,
        //       border: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        //       ),
        //       disabledBorder: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        //       ),
        //       enabledBorder: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        //       ),
        //       focusedBorder: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        //       ),
        //       errorBorder: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: Colors.red, width: width * 0.004),
        //       ),
        //       focusedErrorBorder: OutlineInputBorder(
        //         borderRadius: BorderRadius.circular(width * 0.03),
        //         borderSide: BorderSide(color: Colors.red, width: width * 0.004),
        //       ),
        //     ),
        //   ),
        // );
      ],
    );
  }
}

// import 'package:desa/utils/constants/app_colors.dart';
// import 'package:desa/utils/validators/validators.dart';
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// class CustomTextField extends StatelessWidget {
//   final TextEditingController? controller;
//   final String hintText;
//   final TextStyle? textStyle;
//   final Color? hintTextColor;
//   final Color? fillColor;
//   final int? maxLines;
//   final int? maxLength;
//   final double? textFieldHeight;
//   final FocusNode? focusNode;
//   final Function(String)? onChange;
//   final Function(String)? onSubmit;
//   final TextInputType? keyboardType;
//   final bool? typingEnabled;
//   final bool? isPassword;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;

//   final String? Function(String?)? validator;
//   final bool isNotesField; // **NEW: Determines if this is the Notes Field**
//   final VoidCallback? onTap;
//   final String? Function(String?)? validation;

//   const CustomTextField({
//     super.key,
//     this.validation,
//     this.controller,
//     required this.hintText,
//     this.onChange,
//     this.textFieldHeight,
//     this.fillColor,
//     this.focusNode,
//     this.onSubmit,
//     this.maxLines,
//     this.maxLength,
//     this.hintTextColor,
//     this.keyboardType,
//     this.typingEnabled,
//     this.textStyle,
//     this.isPassword = false,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.validator,
//     this.isNotesField = false, // Default: False, True only for Notes
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;

//     return SizedBox(
//       height:
//           isNotesField
//               ? null
//               : textFieldHeight ?? height * 0.08, // Dynamic height for Notes
//       child: TextFormField(
//         onTap: onTap,
//         onTapOutside: (event) => FocusScope.of(context).unfocus(),
//         enabled: typingEnabled ?? true,
//         keyboardType: keyboardType,
//         maxLength: maxLength,
//         onChanged: onChange,
//         controller: controller,
//         cursorColor: Colors.green,
//         maxLines: isNotesField ? null : maxLines ?? 1, // Expands for Notes
//         minLines: isNotesField ? 3 : 1, // Notes start with 3 lines
//         obscureText: isPassword ?? false,
//         validator: validator,
//         style:
//             textStyle ??
//             GoogleFonts.montserrat(
//               color: Colors.black,
//               fontSize: width * 0.045,
//               fontWeight: FontWeight.w500,
//             ),
//         decoration: InputDecoration(
//           prefixIcon:
//               prefixIcon != null
//                   ? Padding(
//                     padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//                     child: prefixIcon,
//                   )
//                   : null,
//           suffixIcon:
//               suffixIcon != null
//                   ? Padding(
//                     padding: EdgeInsets.symmetric(horizontal: width * 0.01),
//                     child: suffixIcon,
//                   )
//                   : null,
//           hintText: hintText,
//           hintStyle: GoogleFonts.montserrat(
//             color: hintTextColor ?? AppColor.textGreyColor,
//             fontSize: width * 0.04,
//             fontWeight: FontWeight.w500,
//           ),
//           contentPadding: EdgeInsets.symmetric(
//             vertical: height * 0.013,
//             horizontal: width * 0.04,
//           ),
//           fillColor: fillColor ?? Colors.white,
//           filled: true,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
//           ),
//           disabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
//           ),
//           errorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: Colors.red, width: width * 0.004),
//           ),
//           focusedErrorBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(width * 0.04),
//             borderSide: BorderSide(color: Colors.red, width: width * 0.004),
//           ),
//         ),
//       ),
//     );
//   }
// }
