import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

void showDriverDetailBottomSheet(
  BuildContext context,
  BiddingController controller,
) {
  final sizer = AppSizer(context);

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    sheetAnimationStyle: AnimationStyle(
      duration: Duration(milliseconds: 500),
      reverseDuration: Duration(milliseconds: 500),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(32))),
    ),
    builder: (context) {
      final sizer = AppSizer(context);
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Obx(() {
            if (controller.isBidDetailLoading.value) {
              return SizedBox(
                height: sizer.h(400),
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColor.texthighlight,
                  ),
                ),
              );
            }

            final bidDetail = controller.selectedBidDetail.value;
            if (bidDetail == null) {
              return SizedBox(
                height: sizer.h(200),
                child: Center(
                  child: MyMontserratText(text: "No details available"),
                ),
              );
            }

            final driver = bidDetail.driver;

            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(21),
                  vertical: sizer.h(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: sizer.w(32),
                              backgroundImage: NetworkImage(
                                driver?.personalimage ??
                                    'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                              ),
                            ),
                            SizedBox(height: sizer.h(8)),
                            MyMontserratText(
                              text: driver?.fullName ?? "No Name",
                              color: AppColor.black,
                              fontSize: sizer.w(20),
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        Container(
                          height: sizer.w(65),
                          width: sizer.w(116),
                          alignment: Alignment.center,
                          padding: EdgeInsets.symmetric(
                            horizontal: sizer.w(4),
                            vertical: sizer.w(2),
                          ),
                          decoration: BoxDecoration(
                            color: AppColor.greenText.withAlpha(
                              (.1 * 255).round(),
                            ),
                            borderRadius: BorderRadius.circular(sizer.w(9)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MyMontserratText(
                                text:
                                    "${bidDetail.bidAmount}${controller.tripData.value?.currency ?? '﷼'}",
                                fontSize: sizer.w(20),
                                color: AppColor.greenText,
                                fontWeight: FontWeight.w700,
                              ),
                              MyMontserratText(
                                text: "Bid Price",
                                fontSize: sizer.w(14),
                                color: AppColor.textGrey,
                                fontWeight: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: sizer.h(9)),

                    /// Info Rows
                    _infoRow(
                      "Total Deliveries",
                      "35",
                      context,
                    ), // Assuming static for now as per design OR if API provides it
                    _infoRow("Experience", "5 years", context),
                    _infoRow("License Plate Number", "ABC-1234", context),
                    _infoRow(
                      "Vehicle Type",
                      controller.tripData.value?.truck?.name ?? "N/A",
                      context,
                    ),

                    SizedBox(height: sizer.h(23)),

                    MyMontserratText(
                      text:
                          'Experienced driver with 5+ years in logistics and cargo handling. Specializes in delivering fragile and large items with utmost care and efficiency',
                      fontSize: sizer.w(14),
                      fontWeight: FontWeight.w300,
                      color: AppColor.mainBlack,
                      maxLines: 3,
                    ),

                    SizedBox(height: sizer.h(23)),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyMontserratText(
                        text: "User Reviews",
                        fontSize: sizer.w(14),
                        color: AppColor.mainBlack,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Placeholder reviews as the actual review list might not be in the bidder detail yet
                    _reviewTile(
                      context,
                      name: "Jane Cooper",
                      imageUrl:
                          "https://i.pinimg.com/736x/b8/5e/9d/b85e9df9e9b75bcce3a767eb894ef153.jpg",
                      rating: 4,
                      comment:
                          "John was punctual and handled my items carefully. Highly recommended!",
                    ),
                    const SizedBox(height: 8),
                    _reviewTile(
                      context,
                      name: "Jane Cooper",
                      imageUrl:
                          "https://i.pinimg.com/736x/54/78/4f/54784fb4cb21744c5ec16b2148db06bb.jpg",
                      rating: 4,
                      comment:
                          "John was punctual and handled my items carefully. Highly recommended!",
                    ),

                    SizedBox(height: sizer.w(11)),

                    ReusableButton2(
                      onTap: () {
                        context.pop(); // Close current bottom sheet
                        int amountInHalalas = 0;
                        try {
                          amountInHalalas = (double.parse(bidDetail.bidAmount.toString()) * 100).toInt();
                        } catch (e) {
                          amountInHalalas = 10000; // Fallback
                        }
                        
                        context.pushNamed(
                          RouteConstants.moyasarPayment,
                          extra: {
                            'amount': amountInHalalas,
                            'description': 'Driver Payment: ${driver?.fullName ?? "No Name"}',
                          },
                        );
                      },
                      height: sizer.h(56),
                      width: sizer.w(430),
                      text: 'Select Driver',
                      isEnable: true,
                      textColor: AppColor.bgColor,
                      borderRadius: 10,
                    ),
                    SizedBox(height: sizer.w(11)),
                  ],
                ),
              ),
            );
          }),
        ),
      );
    },
  );
}

Widget _infoRow(String title, String value, BuildContext context) {
  final sizer = AppSizer(context);
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: sizer.w(172),
          child: MyMontserratText(
            text: title,
            fontSize: sizer.w(14),
            color: AppColor.mainBlack,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          width: sizer.w(21),
          child: MyMontserratText(
            text: ':',
            fontSize: sizer.w(14),
            color: AppColor.mainBlack,
          ),
        ),

        MyMontserratText(
          text: value,
          fontSize: sizer.w(14),
          color: AppColor.dateGrey,
          fontWeight: FontWeight.w500,
        ),
      ],
    ),
  );
}

Widget _reviewTile(
  BuildContext context, {
  required String name,
  required String imageUrl,
  required int rating,
  required String comment,
}) {
  final sizer = AppSizer(context);
  return Container(
    padding: EdgeInsets.all(sizer.w(9)),
    decoration: BoxDecoration(
      border: Border.all(color: AppColor.textfieldColor),
      borderRadius: BorderRadius.circular(sizer.w(6)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(imageUrl),
              radius: sizer.w(26),
            ),
            SizedBox(width: sizer.w(4)),
            MyMontserratText(
              text: name,
              color: AppColor.mainBlack,
              fontWeight: FontWeight.w500,
              fontSize: sizer.w(14),
            ),
            const Spacer(),
            RatingBarIndicator(
              rating: rating.toDouble(),
              itemPadding: EdgeInsets.all(sizer.w(2)),
              itemBuilder:
                  (context, index) => SvgPicture.asset(
                    AppSvg.ratingStar,
                    colorFilter: ColorFilter.mode(
                      AppColor.texthighlight,
                      BlendMode.srcIn,
                    ),
                  ),
              itemCount: 5,
              itemSize: 18,
              direction: Axis.horizontal,
            ),
          ],
        ),
        SizedBox(height: sizer.h(5)),
        MyMontserratText(
          text: comment,
          color: AppColor.grey,
          fontSize: sizer.w(12),
          fontWeight: FontWeight.w400,
          maxLines: 2,
        ),
      ],
    ),
  );
}
