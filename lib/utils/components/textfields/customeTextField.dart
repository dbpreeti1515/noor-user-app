import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import '../../constants/app_colors.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final double? hintSize;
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
  final bool isNotesField;
  final VoidCallback? onTap;
  final String? Function(String?)? validation;
  final FontWeight? labalFontWeight;
  final double? borderRadius;
  final bool? readOnly;
  final Color? textFieldColor;
  final Color? cursorColor;
  final double? cursorHeight;
  final FontWeight? hintWeight;
  final double? cursorWidth;
  final double? labalheight;
  final bool? autofocus;
  final double? contentPadding;
  final double? labalSize;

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
    this.readOnly,
    this.cursorColor,
    this.textFieldColor,
    this.cursorHeight,
    this.hintWeight,
    this.cursorWidth,
    this.contentPadding,
    this.hintSize,
    this.autofocus,
    this.labalheight,
    this.labalSize,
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
              fontSize: labalSize ?? width * .037,
              fontWeight: labalFontWeight ?? FontWeight.w600,
              color: AppColor.shelterBlack,
            )
            : SizedBox.shrink(),
        SizedBox(height: labalheight ?? height * .01),
        SizedBox(
          // height: isNotesField ? null : textFieldHeight ?? width * 0.135,
          child: TextFormField(
            readOnly: readOnly ?? false,
            onTap: onTap,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            enabled: typingEnabled ?? true,
            keyboardType: keyboardType,
            autofocus: autofocus ?? false,
            maxLength: maxLength,
            onChanged: onChange,
            controller: controller,
            cursorHeight: cursorHeight,
            cursorWidth: cursorWidth ?? 2.0,
            cursorColor: cursorColor ?? Colors.green,
            maxLines: isNotesField ? null : maxLines ?? 1,
            minLines: isNotesField ? 3 : 1,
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

                fontSize: hintSize ?? width * 0.037,
                fontWeight: hintWeight ?? FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: contentPadding ?? height * 0.013,
                horizontal: width * 0.04,
              ),
              fillColor: fillColor ?? Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(
                  color: textFieldColor ?? AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(color: Colors.red, width: width * 0.004),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(
                  borderRadius ?? width * 0.03,
                ),
                borderSide: BorderSide(color: Colors.red, width: width * 0.004),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PickupDetails {
  final String name;
  final String phone;
  final String address;
  final String label;

  PickupDetails({
    required this.name,
    required this.phone,
    required this.address,
    required this.label,
  });
}

class PickupDetailCard extends StatelessWidget {
  final PickupDetails? pickupDetails;
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final bool showRemoveIcon;

  const PickupDetailCard({
    super.key,
    required this.label,
    required this.pickupDetails,
    required this.onTap,
    this.onRemove,
    this.showRemoveIcon = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: height * 0.010), // Space for label
            padding: EdgeInsets.all(width * 0.020),
            decoration: BoxDecoration(
              color: AppColor.white,
              border: Border.all(color: AppColor.textfieldColor, width: 1.2),
              borderRadius: BorderRadius.circular(width * 0.02),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(width * .02),
                  child: SvgPicture.asset(
                    AppSvg.shipping,
                    width: width * 0.05,
                    height: width * 0.05,
                  ),
                ),
                SizedBox(width: width * 0.035),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.005),
                      if (pickupDetails != null) ...[
                        MyMontserratText(
                          text:
                              '${pickupDetails!.name} • ${pickupDetails!.phone}',
                          fontSize: width * 0.030,
                          fontWeight: FontWeight.w600,
                          color: AppColor.textBlackColor,
                        ),
                        SizedBox(height: height * .008),
                        MyMontserratText(
                          text: pickupDetails!.address,
                          fontSize: width * 0.028,
                          color: AppColor.textGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ] else ...[
                        MyMontserratText(
                          text: 'Enter Details',
                          fontSize: width * 0.038,
                          fontWeight: FontWeight.w500,
                          color: AppColor.textGreyColor,
                        ),
                      ],
                    ],
                  ),
                ),
                if (showRemoveIcon)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * .02,
                      vertical: height * .01,
                    ),
                    child: GestureDetector(
                      onTap: onRemove,
                      child: SvgPicture.asset(
                        AppSvg.crossIcon2,
                        colorFilter: ColorFilter.mode(
                          AppColor.textGreyColor,
                          BlendMode.srcIn,
                        ),
                        width: width * 0.05,
                        height: width * 0.05,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Label
          Positioned(
            left: width * 0.04,
            top: 0,
            child: Container(
              color: AppColor.white,
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: MyMontserratText(
                text: label,
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
