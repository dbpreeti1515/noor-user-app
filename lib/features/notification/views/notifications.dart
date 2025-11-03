import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class Notifications extends StatelessWidget {
  const Notifications({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Notification',
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppSvg.alertNotify),
            SizedBox(height: mq.width * .05),
            MyMontserratText(
              text: 'No notification',
              color: AppColor.black,
              fontWeight: FontWeight.w600,
              fontSize: mq.width * .047,
            ),
          ],
        ),
      ),
    );
  }
}
