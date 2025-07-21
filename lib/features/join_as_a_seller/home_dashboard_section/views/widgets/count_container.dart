import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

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
    var mq = MediaQuery.of(context).size;
    return Container(
      alignment: Alignment.center,
      height: mq.width * .26,
      width: mq.width * .42,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(mq.width * .035),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyMontserratText(
            text: title,
            fontSize: mq.width * .041,
            color: AppColor.shelterBlack,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: mq.width * .02),
          MyMontserratText(
            text: count,
            fontSize: mq.width * .055,
            color: AppColor.shelterBlack,
            fontWeight: FontWeight.w700,
          ),
        ],
      ),
    );
  }
}
