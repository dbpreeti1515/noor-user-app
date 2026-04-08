import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/controller/Customer_bidding_screen_controller.dart';

void showDriverDetailBottomSheet(
  BuildContext context,
  CustomerBiddingController controller,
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
                    color: AppColor.primaryColor2,
                  ),
                ),
              );
            }

            final bidDetail = controller.selectedBidDetail.value;
            if (bidDetail == null) {
              return SizedBox(
                height: sizer.h(200),
                child: Center(
                  child: MyMontserratText(text: L10n.tr.noDetailsAvailable),
                ),
              );
            }

            final driver = bidDetail.driver;
            final reviews = bidDetail.reviews ?? [];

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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    height: sizer.w(65),
                                    width: sizer.w(65),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                    ),
                                    clipBehavior: Clip.antiAlias,
                                    child:
                                        driver?.personalimage != null
                                            ? Image.network(
                                              driver!.personalimage!,
                                              fit: BoxFit.cover,
                                              height: sizer.w(65),
                                              loadingBuilder: (
                                                context,
                                                child,
                                                loadingProgress,
                                              ) {
                                                if (loadingProgress == null) {
                                                  return child;
                                                }
                                                return Center(
                                                  child: Container(
                                                    width: sizer.w(52),
                                                    height: sizer.w(52),
                                                    padding: EdgeInsets.all(
                                                      sizer.w(10),
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.transparent,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            100,
                                                          ),
                                                    ),
                                                    child: CircularProgressIndicator(
                                                      strokeWidth: 1.5,
                                                      color:
                                                          AppColor
                                                              .containerColor2,
                                                      value:
                                                          loadingProgress
                                                                      .expectedTotalBytes !=
                                                                  null
                                                              ? loadingProgress
                                                                      .cumulativeBytesLoaded /
                                                                  loadingProgress
                                                                      .expectedTotalBytes!
                                                              : null,
                                                    ),
                                                  ),
                                                );
                                              },
                                              errorBuilder: (
                                                context,
                                                error,
                                                stackTrace,
                                              ) {
                                                return Icon(Icons.person);
                                              },
                                            )
                                            : Icon(Icons.person),
                                  ),
                                  SizedBox(height: sizer.h(8)),
                                  MyMontserratText(
                                    text: driver?.fullName ?? "No Name",
                                    color: AppColor.black,
                                    fontSize: sizer.w(20),
                                    fontWeight: FontWeight.w600,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              height: sizer.h(65),
                              width: sizer.w(140),
                              alignment: Alignment.center,
                              padding: EdgeInsets.symmetric(
                                horizontal: sizer.w(8),
                                vertical: sizer.h(4),
                              ),
                              decoration: BoxDecoration(
                                color: AppColor.greenText.withAlpha(
                                  (.08 * 255).round(),
                                ),
                                borderRadius: BorderRadius.circular(
                                  sizer.w(12),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FittedBox(
                                    child: MyMontserratText(
                                      text:
                                          "${bidDetail.bidAmount} ${controller.tripData.value?.currency ?? ''}",
                                      fontSize: sizer.w(20),
                                      color: AppColor.greenText,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  MyMontserratText(
                                    text: L10n.tr.bidPrice,
                                    fontSize: sizer.w(12),
                                    color: AppColor.textGrey,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: 0.1, curve: Curves.easeOutQuad),

                    SizedBox(height: sizer.h(9)),

                    /// Info Rows
                    Column(
                      children: [
                            _infoRow(
                              L10n.tr.totalDeliveries,
                              driver?.totalDeliveries ?? "N/A",
                              context,
                            ),
                            _infoRow(
                              L10n.tr.experience,
                              driver?.experience ?? "N/A",
                              context,
                            ),
                            _infoRow(
                              L10n.tr.licensePlateNumber,
                              driver?.licensePlate ?? "N/A",
                              context,
                            ),
                            _infoRow(
                              L10n.tr.vehicleType,
                              controller.tripData.value?.truck?.name ?? "N/A",
                              context,
                            ),
                          ]
                          .animate(interval: 50.ms)
                          .fadeIn(duration: 400.ms)
                          .slideY(begin: 0.1, curve: Curves.easeOutQuad),
                    ),

                    SizedBox(height: sizer.h(23)),

                    MyMontserratText(
                          text: driver?.bio ?? L10n.tr.noDesription,
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w400,
                          color: AppColor.grey,
                          maxLines: 4,
                        )
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideY(begin: 0.1, curve: Curves.easeOutQuad),

                    SizedBox(height: sizer.h(23)),

                    Align(
                          alignment: Alignment.centerLeft,
                          child: MyMontserratText(
                            text: L10n.tr.userReviews,
                            fontSize: sizer.w(14),
                            color: AppColor.mainBlack,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 250.ms)
                        .slideY(begin: 0.1, curve: Curves.easeOutQuad),
                    const SizedBox(height: 12),

                    if (reviews.isEmpty)
                      Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: sizer.h(20),
                            ),
                            child: Center(
                              child: MyMontserratText(
                                text: L10n.tr.noReviewsForThisDriver,
                                color: AppColor.grey,
                                fontSize: sizer.w(14),
                              ),
                            ),
                          )
                          .animate()
                          .fadeIn(delay: 300.ms)
                          .slideY(begin: 0.1, curve: Curves.easeOutQuad)
                    else
                      Column(
                        children: reviews
                            .map(
                              (review) => Padding(
                                padding: EdgeInsets.only(bottom: sizer.h(8)),
                                child: _reviewTile(
                                  context,
                                  name: review.fullName ?? "Anonymous",
                                  imageUrl:
                                      review.personalimage ??
                                      'https://cdn-icons-png.flaticon.com/512/149/149071.png',
                                  rating: review.ratings?.toInt() ?? 0,
                                  comment: review.comment ?? "No comment",
                                ),
                              ),
                            )
                            .toList()
                            .animate(interval: 70.ms)
                            .fadeIn(duration: 400.ms)
                            .slideY(begin: 0.1, curve: Curves.easeOutQuad),
                      ),

                    SizedBox(height: sizer.w(11)),

                    Obx(
                      () => ReusableButton2(
                            onTap: () {
                              controller.initiatePayment(context, bidDetail);
                            },
                            height: sizer.h(56),
                            width: sizer.w(430),

                            text: L10n.tr.selectDriver,
                            isLoading: controller.isLoading.value,
                            isEnable: true,
                            textColor: AppColor.bgColor,
                            borderRadius: 10,
                          )
                          .animate()
                          .fadeIn(delay: 350.ms)
                          .slideY(
                            begin: 0.2,
                            duration: 200.ms,
                            curve: Curves.easeOutQuad,
                          )
                          .scale(duration: 200.ms, curve: Curves.easeOutBack),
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
