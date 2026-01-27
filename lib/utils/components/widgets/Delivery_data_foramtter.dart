import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DeliveryDataForamtter extends StatelessWidget {
  final String? name;
  final String? dateTitle;
  final String? date;
  final String? phoneTitle;
  final String? phoneNumber;
  final String? timeTitle;
  final String? nameTitle;
  final String? time;
  const DeliveryDataForamtter({
    super.key,
    this.nameTitle,
    this.name,
    this.dateTitle,
    this.date,
    this.phoneTitle,
    this.phoneNumber,
    this.timeTitle,
    this.time,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: nameTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(14),
            ),
            MyMontserratText(
              text: name ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: sizer.w(12),
            ),
            SizedBox(height: sizer.h(9)),
            MyMontserratText(
              text: dateTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(14),
            ),
            MyMontserratText(
              text: date ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: sizer.w(12),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: phoneTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(14),
            ),
            MyMontserratText(
              text: phoneNumber ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: sizer.w(12),
            ),
            SizedBox(height: sizer.h(9)),
            MyMontserratText(
              text: timeTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(14),
            ),
            MyMontserratText(
              text: time ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: sizer.w(12),
            ),
          ],
        ),
      ],
    );
  }
}
