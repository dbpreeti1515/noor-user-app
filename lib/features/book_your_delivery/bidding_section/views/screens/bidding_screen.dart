import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/delievery_card.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_bids_tile.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_detail_bottomsheet.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BiddingScreen extends StatelessWidget {
  const BiddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(BiddingController());

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.bidding),
      body: Center(
        child: Obx(() {
          if (controller.isBiddingAvailable.value) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(sizer.w(17)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BidTimerWidget(),
                    SizedBox(height: sizer.h(14)),
                    DeliveryCardWidget(),
                    SizedBox(height: sizer.h(14)),
                    SizedBox(
                      width: sizer.w(387),
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(sizer.w(6)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: sizer.h(9)),
                              MyMontserratText(
                                text: L10n.tr.driverBids,
                                color: AppColor.black,
                                fontSize: sizer.w(14),
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: sizer.h(9)),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: 5,
                                itemBuilder: (context, index) {
                                  return DriverBidsTile(
                                    imageUrl:
                                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                    name: 'Esther Howard',
                                    rate: "110﷼",
                                    rating: '4.8',
                                    onTap: () {
                                      showDriverDetailBottomSheet(context);
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(AppSvg.emptyBidding),
                SizedBox(height: sizer.h(19)),
                MyMontserratText(
                  text: L10n.tr.emptyBidding,
                  maxLines: 2,
                  color: AppColor.textBlackColor,
                  fontSize: sizer.w(17),
                  fontWeight: FontWeight.normal,
                  textAlign: TextAlign.center,
                ),
              ],
            );
          }
        }),
      ),
    );
  }
}
