import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CountContainer extends StatelessWidget {
  final String title;
  final int count;
  final Color color;
  final Function()? onTap;
  const CountContainer({
    super.key,
    required this.title,
    required this.count,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(
            vertical: sizer.w(25),
            horizontal: sizer.w(5),
          ),
          width: sizer.w(181),
          alignment: Alignment.center,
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
                maxLines: 3,
              ),
              SizedBox(height: sizer.w(9)),
              MyMontserratText(
                text: count.toString(),
                fontSize: sizer.w(24),
                color: AppColor.shelterBlack,
                fontWeight: FontWeight.w700,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
