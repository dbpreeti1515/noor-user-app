import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
  
class DemoNotification extends StatelessWidget {
  const DemoNotification({super.key});

  @override
  Widget build(BuildContext context) {
    // var mq = MediaQuery.of(context).size;
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Notification',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppSvg.alertNotify),
            SizedBox(height: sizer.h(15)),
            MyMontserratText(
              text: 'No Notification',
              color: AppColor.black,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w500,
            ),
          ],
        ),
      ),
    );
  }
}












