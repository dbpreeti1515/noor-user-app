import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ReusableButton extends StatelessWidget {
  final VoidCallback? onTap;
  final double? height;
  final double? width;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final double? borderRadius;
  final TextStyle? textStyle;
  final BorderSide? borderSide;
  final IconData? iconData;
  final Widget? image;
  final Color? iconColor;
  final bool isLoading;

  const ReusableButton({
    super.key,
    this.onTap,
    this.height,
    this.width,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.borderRadius,
    this.textStyle,
    this.borderSide,
    this.iconData,
    this.iconColor,
    this.image,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return GestureDetector(
      onTap: (!isLoading && onTap != null) ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        height: height ?? sizer.h(48),
        width: width ?? sizer.w(390),
        decoration: BoxDecoration(
          color: backgroundColor,
          border:
              borderSide != null
                  ? Border.fromBorderSide(borderSide!)
                  : Border.all(color: backgroundColor, width: 1),
          borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),
        ),
        child:
            isLoading
                ? SizedBox(
                  height: sizer.w(22),
                  width: sizer.w(22),
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(textColor),
                  ),
                )
                : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    iconData != null
                        ? Row(
                          children: [
                            Icon(iconData, color: iconColor ?? textColor),
                            SizedBox(width: sizer.w(8)),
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
                            decoration: TextDecoration.none,
                            fontSize: sizer.w(16),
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
  final double? height;
  final double? width;
  final String text;
  final Color textColor;
  final double? borderRadius;
  final bool isEnable;
  final Widget? iconImage;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? buttonColor;
  final Color? borderColor;
  final bool isLoading;

  const ReusableButton2({
    super.key,
    required this.onTap,
    this.height,
    this.width,
    required this.text,
    required this.textColor,
    this.borderRadius,
    this.isEnable = true,
    this.iconImage,
    this.fontSize,
    this.fontWeight,
    this.buttonColor,
    this.borderColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return GestureDetector(
      onTap: (isEnable && !isLoading) ? onTap : null,
      child: Container(
        alignment: Alignment.center,
        height: height ?? sizer.h(48),
        width: width ?? sizer.w(390),
        decoration: BoxDecoration(
          color:
              (isEnable && !isLoading)
                  ? buttonColor ?? AppColor.greenText
                  : AppColor.textfieldColor,
          borderRadius: BorderRadius.circular(borderRadius ?? sizer.w(8)),

          border: Border.all(
            color: borderColor ?? Colors.transparent,
            width: borderColor != null ? 1 : 0,
          ),
        ),
        child:
            isLoading
                ? SizedBox(
                  height: sizer.w(22),
                  width: sizer.w(22),
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColor.primaryColor2,
                    ),
                  ),
                )
                : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    iconImage ?? SizedBox(),
                    iconImage != null
                        ? SizedBox(width: sizer.w(8))
                        : SizedBox.shrink(),
                    MyMontserratText(
                      text: text,
                      fontSize: fontSize ?? sizer.w(16),
                      fontWeight: fontWeight ?? FontWeight.w600,
                      color: textColor,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                  ],
                ),
      ),
    );
  }
}
