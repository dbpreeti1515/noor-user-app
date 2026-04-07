import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomContainer extends StatelessWidget {
  final String? title;
  final String? title2;
  final double? height;
  final void Function()? onTap;
  const CustomContainer({
    super.key,
    this.title,
    this.title2,
    this.onTap,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        height: height ?? sizer.w(65),
        decoration: BoxDecoration(
          border: Border.all(width: sizer.w(2), color: AppColor.textfieldColor),
          borderRadius: BorderRadius.circular(sizer.w(10)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                style: GoogleFonts.montserrat(
                  fontSize: sizer.w(18),
                  fontWeight: FontWeight.w700,
                ),
                children: [
                  TextSpan(
                    text: '${title.toString()} ',
                    style: TextStyle(color: AppColor.textColor),
                  ),
                  TextSpan(
                    text: title2.toString(),
                    style: TextStyle(color: AppColor.greenText),
                  ),
                ],
              ),
            ),
            Container(
              height: sizer.h(93),
              width: sizer.w(43),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColor.bgIcon,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward,
                color: AppColor.textColor,
                size: sizer.w(21),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






