import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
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
  final double? height;
  final int? minLines;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    this.controller,
    required this.hintText,
    this.onChange,
    this.fillColor,
    this.focusNode,
    this.onSubmit,
    this.maxLines,
    this.minLines,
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
    this.height,
    this.labalSize,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        labalText != null
            ? MyMontserratText(
              text: labalText ?? '',
              fontSize: labalSize ?? sizer.w(16),
              fontWeight: labalFontWeight ?? FontWeight.w600,
              color: AppColor.shelterBlack,
            )
            : SizedBox.shrink(),
        SizedBox(height: labalheight ?? sizer.h(8)),
        SizedBox(
          child: TextFormField(
            // textDirection: TextDirection.ltr,
            // textAlign: TextAlign.left,
            readOnly: readOnly ?? false,
            onTap: onTap,
            onTapOutside: (event) => FocusScope.of(context).unfocus(),
            onFieldSubmitted: (_) {
              FocusScope.of(context).unfocus();
            },
            enabled: typingEnabled ?? true,
            keyboardType: keyboardType,
            autofocus: autofocus ?? false,
            onChanged: onChange,
            inputFormatters: inputFormatters,
            controller: controller,
            cursorHeight: cursorHeight,
            cursorWidth: cursorWidth ?? 2.0,
            cursorColor: cursorColor ?? Colors.green,
            maxLines: isNotesField ? null : maxLines ?? 1,
            minLines: isNotesField ? minLines ?? 2 : 1,
            obscureText: isPassword ?? false,
            validator: validator,
            style:
                textStyle ??
                GoogleFonts.montserrat(
                  color: Colors.black,
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w500,
                ),
            decoration: InputDecoration(
              isDense: true,
              prefixIcon:
                  prefixIcon != null
                      ? Padding(
                        padding: EdgeInsets.only(
                          top: sizer.h(16),
                          bottom: sizer.h(16),
                          left: sizer.w(10),
                        ),
                        child: prefixIcon,
                      )
                      : null,
              suffixIcon:
                  suffixIcon != null
                      ? Padding(
                        padding: EdgeInsets.only(
                          top: sizer.h(16),
                          bottom: sizer.h(16),
                          right: sizer.w(10),
                        ),
                        child: suffixIcon,
                      )
                      : null,
              hintText: hintText,
              hintStyle: GoogleFonts.montserrat(
                color: hintTextColor ?? AppColor.textGreyColor,
                fontSize: hintSize ?? sizer.w(14),
                fontWeight: hintWeight ?? FontWeight.w500,
              ),
              contentPadding: EdgeInsets.symmetric(
                vertical: contentPadding ?? sizer.h(14),
                horizontal: sizer.w(16),
              ),
              fillColor: fillColor ?? Colors.white,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: textFieldColor ?? AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(
                  color: AppColor.textfieldColor,
                  width: 1.4,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(color: Colors.red, width: sizer.w(1.4)),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
                borderSide: BorderSide(color: Colors.red, width: sizer.w(1.4)),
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
    final sizer = AppSizer(context);

    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            margin: EdgeInsets.only(top: sizer.h(9)), // Space for label
            padding: EdgeInsets.all(sizer.w(9)),
            decoration: BoxDecoration(
              color: AppColor.white,
              border: Border.all(color: AppColor.textfieldColor, width: 1.2),
              borderRadius: BorderRadius.circular(sizer.w(9)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(sizer.w(9)),
                  child: SvgPicture.asset(
                    AppSvg.shipping,
                    width: sizer.w(21),
                    height: sizer.w(21),
                  ),
                ),
                SizedBox(width: sizer.w(15)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: sizer.h(5)),
                      if (pickupDetails != null) ...[
                        MyMontserratText(
                          text:
                              '${pickupDetails!.name} • ${pickupDetails!.phone}',
                          fontSize: sizer.w(13),
                          fontWeight: FontWeight.w600,
                          color: AppColor.textColor,
                        ),
                        MyMontserratText(
                          text: pickupDetails!.address,
                          fontSize: sizer.w(13),
                          color: AppColor.textGreyColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ] else ...[
                        MyMontserratText(
                          text: 'Enter Details',
                          fontSize: sizer.w(16),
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
                      horizontal: sizer.w(9),
                      vertical: sizer.h(9),
                    ),
                    child: GestureDetector(
                      onTap: onRemove,
                      child: SvgPicture.asset(
                        AppSvg.crossIcon2,
                        colorFilter: ColorFilter.mode(
                          AppColor.textGreyColor,
                          BlendMode.srcIn,
                        ),
                        width: sizer.w(21),
                        height: sizer.w(21),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          // Label
          Positioned(
            left: sizer.w(17),
            top: 0,
            child: Container(
              color: AppColor.white,
              padding: EdgeInsets.symmetric(horizontal: 6),
              child: MyMontserratText(
                text: label,
                fontSize: sizer.w(15),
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
