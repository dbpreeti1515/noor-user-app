import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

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
    final mq = MediaQuery.sizeOf(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: mq.width * 0.05),
        height: height ?? mq.height * .075,
        decoration: BoxDecoration(
          border: Border.all(
            width: mq.width * 0.004,
            color: AppColor.textfieldColor,
          ),
          borderRadius: BorderRadius.circular(mq.width * 0.02),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                style: GoogleFonts.montserrat(
                  fontSize: mq.height * .021,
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
              height: mq.height * .1,
              width: mq.width * .1,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColor.bgIcon,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward,
                color: AppColor.textColor,
                size: mq.width * .05,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
