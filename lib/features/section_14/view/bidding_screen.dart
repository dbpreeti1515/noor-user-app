import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BiddingScreen extends StatelessWidget {
  const BiddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(title: 'Bidding'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(AppSvg.emptyBidding),
            SizedBox(height: mq.height * .02),
            MyMontserratText(
              text: AppStrings.emptyBidding,
              maxLines: 2,
              color: AppColor.textBlackColor,
              fontSize: mq.width * .04,
              fontWeight: FontWeight.normal,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
