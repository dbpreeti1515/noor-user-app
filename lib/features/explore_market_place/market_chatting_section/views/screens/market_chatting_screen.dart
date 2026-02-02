import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class MarketChattingScreen extends StatelessWidget {
  const MarketChattingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.white,
      body: Center(
        child: MyMontserratText(
          text: 'Market Chatting Screen',
          fontSize: sizer.w(20),
          fontWeight: FontWeight.w700,
          color: AppColor.black,
        ),
      ),
    );
  }
}
