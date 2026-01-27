import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CountContainer extends StatelessWidget {
  final String title;
  final String count;
  final Color color;
  const CountContainer({
    super.key,
    required this.title,
    required this.count,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      alignment: Alignment.center,
      height: sizer.w(112),
      width: sizer.w(181),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(sizer.w(15)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyMontserratText(
            text: title,
            fontSize: sizer.w(18),
            color: AppColor.shelterBlack,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: sizer.w(9)),
          MyMontserratText(
            text: count,
            fontSize: sizer.w(24),
            color: AppColor.shelterBlack,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
