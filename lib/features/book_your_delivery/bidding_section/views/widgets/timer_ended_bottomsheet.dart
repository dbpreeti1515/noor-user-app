import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class TimerEndedBottomSheet extends StatelessWidget {
  const TimerEndedBottomSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const TimerEndedBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      padding: EdgeInsets.all(sizer.w(20)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.timer_off, size: 64, color: Colors.orange),
          SizedBox(height: sizer.h(16)),
          const MyMontserratText(
            text: "Bidding Ended",
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(height: sizer.h(8)),
          const MyMontserratText(
            text: "The bidding period for this trip has ended.",
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizer.h(24)),
          ReusableButton2(
            text: "Back to Home",
            onTap: () {
              context.goNamed(RouteConstants.deliveryDashboard);
            },
            width: double.infinity,
            buttonColor: AppColor.primaryColor2,
            textColor: Colors.white,
          ),
        ],
      ),
    );
  }
}
