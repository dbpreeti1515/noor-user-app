import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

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
    var mq = MediaQuery.of(context).size;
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
              fontSize: mq.width * .033,
            ),
            MyMontserratText(
              text: name ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: mq.width * .027,
            ),
            SizedBox(height: mq.height * .015),
            MyMontserratText(
              text: dateTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: mq.width * .033,
            ),
            MyMontserratText(
              text: date ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: mq.width * .027,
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
              fontSize: mq.width * .033,
            ),
            MyMontserratText(
              text: phoneNumber ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: mq.width * .027,
            ),
            SizedBox(height: mq.height * .015),
            MyMontserratText(
              text: timeTitle ?? '',
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              fontSize: mq.width * .033,
            ),
            MyMontserratText(
              text: time ?? '',
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
              fontSize: mq.width * .027,
            ),
          ],
        ),
      ],
    );
  }
}
