import 'package:flutter/material.dart';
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
        padding: const EdgeInsets.all(10.0),
        height: height ?? mq.height * .075,
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: AppColor.borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: mq.height * .025,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: '${title.toString()} ',
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: title2.toString(),
                    style: TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
            Container(
              height: mq.height * .1,
              width: mq.width * .1,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColor.bgIcon,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward,
                color: AppColor.textColor,
                size: mq.width * .06,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
