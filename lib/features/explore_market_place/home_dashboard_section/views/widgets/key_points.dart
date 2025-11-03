import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class KeyPoints extends StatelessWidget {
  final String? keyPoint;
  const KeyPoints({super.key, this.keyPoint});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: '• ',
          fontSize: mq.width * .032,
          color: AppColor.textColor,
          fontWeight: FontWeight.bold,
          maxLines: 4,
        ),
        Expanded(
          child: MyMontserratText(
            text: keyPoint.toString(),
            fontSize: mq.width * .032,
            color: AppColor.textColor,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.start,
            maxLines: 4,
          ),
        ),
      ],
    );
  }
}
