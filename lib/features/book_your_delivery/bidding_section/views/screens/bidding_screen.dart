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
import 'package:seer_app/utils/constants/app_svg.dart';

class BiddingScreen extends StatelessWidget {
  const BiddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BiddingController());
    var mq = MediaQuery.of(context).size;

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.bidding),

      // floatingActionButton: ElevatedButton(
      //   onPressed: () {
      // final controller = Get.find<BiddingController>();
      // controller.setBiddingAvailable();
      //   },
      //   child: MyMontserratText(
      //     text: 'Bidd Test',
      //     color: AppColor.black,
      //     fontSize: 18,
      //   ),
      // ),
      body: Center(
        child: Obx(() {
          if (controller.isBiddingAvailable.value) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(mq.width * .04),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const BidTimerWidget(),
                    SizedBox(height: mq.height * .015),
                    DeliveryCardWidget(),
                    SizedBox(height: mq.height * .015),
                    SizedBox(
                      width: mq.width * .9,
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(mq.width * .015),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(height: mq.height * .01),
                              MyMontserratText(
                                text: L10n.tr.driverBids,
                                color: AppColor.black,
                                fontSize: mq.width * .032,
                                fontWeight: FontWeight.w600,
                              ),
                              SizedBox(height: mq.height * .01),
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
                SizedBox(height: mq.height * .02),
                MyMontserratText(
                  text: L10n.tr.emptyBidding,
                  maxLines: 2,
                  color: AppColor.textBlackColor,
                  fontSize: mq.width * .04,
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
