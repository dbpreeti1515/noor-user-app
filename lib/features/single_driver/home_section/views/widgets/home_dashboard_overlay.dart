import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class HomeDashboardOverlay extends StatelessWidget {
  final VoidCallback onClose;
  final int tripCount;
  final int bidCount;

  const HomeDashboardOverlay({
    required this.onClose,
    required this.tripCount,
    required this.bidCount,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Stack(
      children: [
        // Full-screen tap detector to close overlay
        Positioned.fill(
          child: GestureDetector(
            onTap: onClose,
            behavior: HitTestBehavior.translucent,
            child: Container(color: Colors.transparent),
          ),
        ),
        // Dashboard content
        Positioned(
          top: sizer.w(193.5),
          left: 0,
          right: 0,
          child: GestureDetector(
            onTap: () {}, // Prevent tap from propagating to background
            child: Material(
              color: Colors.transparent,
              child: Container(
                padding: EdgeInsets.all(sizer.w(17.2)),
                color: AppColor.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    DashboardContainer(
                      count: tripCount,
                      title: L10n.tr.sd_totalTrips,
                    ),
                    DashboardContainer(
                      count: bidCount,
                      title: L10n.tr.sd_totalBids,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class DashboardContainer extends StatelessWidget {
  final int count;
  final String? title;
  const DashboardContainer({super.key, this.count = 0, this.title});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      alignment: Alignment.center,

      height: sizer.h(74.56),
      width: sizer.w(150.5),
      decoration: BoxDecoration(
        border: Border.all(width: sizer.w(0.43), color: AppColor.borderColor),
        borderRadius: BorderRadius.circular(sizer.w(6.45)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          MyMontserratText(
            text: count.toString(),
            fontSize: sizer.w(15.48),
            color: AppColor.shelterBlack,
          ),
          MyMontserratText(
            text: title ?? '',
            fontSize: sizer.w(11.61),
            color: AppColor.sheltenGrey,
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}











