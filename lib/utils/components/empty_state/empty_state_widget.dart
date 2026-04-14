import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class EmptyStateWidget extends StatelessWidget {
  final String title;
  final String? description;
  final String iconPath;
  final double? height;
  final bool isLottie;
  const EmptyStateWidget({
    super.key,
    required this.title,
    this.description,
    required this.iconPath,
    this.height,
    this.isLottie = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      height: height ?? sizer.h(400),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isLottie == true
                ? Lottie.asset(
                  iconPath,
                  height: sizer.w(150),
                  width: sizer.w(150),
                )
                : SvgPicture.asset(
                  iconPath,
                  height: sizer.w(150),
                  width: sizer.w(150),
                ),
            SizedBox(height: sizer.h(20)),
            MyMontserratText(
              text: title,
              fontSize: sizer.w(18),
              fontWeight: FontWeight.w600,
              color: AppColor.grey,
            ),
            if (description != null) ...[
              SizedBox(height: sizer.h(8)),
              MyMontserratText(
                text: description!,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w500,
                color: AppColor.grey,
                textAlign: TextAlign.center,
                maxLines: 5,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
