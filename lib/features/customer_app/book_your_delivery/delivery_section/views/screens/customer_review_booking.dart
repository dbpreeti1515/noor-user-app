import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/controller/review_booking_screen_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/widgets/feedback_bottomsheet.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/review_booking_shimmer.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/widgets/delivery_data_formatter.dart';
import 'package:seer_app/utils/components/container/profile_with_rating.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/utils.dart';

class CustomerReviewBookingScreen extends StatelessWidget {
  const CustomerReviewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    final controller = Get.find<CustomerReviewBookingScreenController>();

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        controller.feedbackController.clear();
        controller.rating.value = 0.0;
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title: L10n.tr.reviewBooking,
          leadingWidth: sizer.w(21),
          leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: sizer.w(24)),
          trailingWidget: Obx(() {
            final orderDetail = controller.orderDetail.value;
            if (controller.isLoading.value) {
              // return Padding(
              //   padding: EdgeInsets.only(right: sizer.w(16)),
              //   child: AppShimerEffect.buildDefaultShimmer(
              //     width: sizer.w(132),
              //     height: sizer.h(34),
              //   ),
              // );
            }
            return orderDetail?.status == "completed" ||
                    orderDetail?.status == "cancelled" ||
                    orderDetail?.status == "active"
                ? SizedBox.shrink()
                : SizedBox.shrink();
            // : Padding(
            //   padding: EdgeInsets.only(right: sizer.w(16)),
            //   child: ReusableButton2(
            //     width: sizer.w(132),
            //     height: sizer.h(34),
            //     onTap: () {
            //       CustomAlertPopup.showCustomAlertPopup(
            //         context: context,
            //         title: L10n.tr.cancelBooking,
            //         description: L10n.tr.cancleDescription,
            //         cancelText: L10n.tr.cancel,
            //         onTapText: L10n.tr.submit,
            //         titleColor: AppColor.redIcon,
            //         controller: controller.cancelController,
            //         hintText: L10n.tr.additionalComment,
            //         insetPadding: EdgeInsets.symmetric(
            //           horizontal: sizer.w(16),
            //         ),
            //         onTap: () {
            //           log(
            //             "1111111211111111${controller.cancelController.toString()}",
            //           );
            //           context.pop();
            //         },
            //         cancelTap: () {
            //           controller.cancelController.clear();
            //           context.pop();
            //         },
            //       );
            //     },
            //     fontSize: sizer.w(14),
            //     text: L10n.tr.cancelBooking,
            //     textColor: AppColor.white,
            //     buttonColor: AppColor.redIcon,
            //   ),
            // );
          }),
        ),
        body: SingleChildScrollView(
          child: Obx(() {
            final orderDetail = controller.orderDetail.value;
            if (controller.isLoading.value) {
              return Center(child: ReviewBookingShimmer());
            }
            if (orderDetail == null) {
              return SizedBox(
                height: sizer.h(700),
                child: Center(
                  child: EmptyStateWidget(
                    iconPath: AppJson.noInternet,
                    title: L10n.tr.somethingWentWrong,
                    description: L10n.tr.bookingDetailNotFound,
                    isLottie: true,
                  ),
                ),
              );
            }
            return Column(
              children: [
                Card(
                  elevation: sizer.w(0.04),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: sizer.w(30),
                      vertical: sizer.w(21),
                    ),
                    child: Column(
                      children: [
                        orderDetail.selectedBid != null
                            ? Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: sizer.w(77),
                                  height: sizer.w(77),
                                  child: Stack(
                                    children: [
                                      ProfileWithRating(
                                        rating:
                                            double.tryParse(
                                              orderDetail.selectedBid?.rating ??
                                                  '',
                                            )?.toStringAsFixed(1) ??
                                            orderDetail.selectedBid?.rating ??
                                            '',
                                        imageUrl:
                                            orderDetail
                                                .selectedBid
                                                ?.bidderProfilePicture ??
                                            '',
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: sizer.w(13)),
                                Expanded(
                                  child: MyMontserratText(
                                    text:
                                        orderDetail.selectedBid?.bidderName ??
                                        '',
                                    color: AppColor.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: sizer.w(17),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: sizer.w(10)),
                                orderDetail?.status == "completed" ||
                                        orderDetail?.status == "cancelled"
                                    ? SizedBox.shrink()
                                    : GestureDetector(
                                      onTap: () {
                                        context.pushNamed(
                                          RouteConstants.customerTripChatScreen,
                                          extra: {
                                            'id': orderDetail.id,
                                            'name':
                                                orderDetail
                                                    .selectedBid
                                                    ?.bidderName,
                                            'imageUrl':
                                                orderDetail
                                                    .selectedBid
                                                    ?.bidderProfilePicture,
                                            'completed':
                                                orderDetail.status ==
                                                "completed",
                                          },
                                        );
                                      },
                                      child: SvgPicture.asset(
                                        AppSvg.chatFrame,
                                        width: sizer.w(44),
                                      ),
                                    ),
                              ],
                            )
                            : SizedBox.shrink(),
                        orderDetail.selectedBid != null
                            ? SizedBox(height: sizer.h(9))
                            : SizedBox.shrink(),
                        orderDetail.selectedBid != null
                            ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                MyMontserratText(
                                  text: "${L10n.tr.finalizeAmount} :",
                                  color: AppColor.primaryBlack,
                                  fontWeight: FontWeight.w500,
                                  fontSize: sizer.w(14),
                                ),
                                MyMontserratText(
                                  text:
                                      "${orderDetail.selectedBid?.finalAmount ?? ''}﷼",
                                  color: AppColor.greenText,
                                  fontSize: sizer.w(22),
                                ),
                              ],
                            )
                            : SizedBox.shrink(),
                        orderDetail.selectedBid != null
                            ? SizedBox(height: sizer.h(9))
                            : SizedBox.shrink(),

                        // Delivery Details
                        Align(
                          alignment: Alignment.centerLeft,
                          child: MyMontserratText(
                            text: L10n.tr.deliveryDetails,
                            color: AppColor.textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: sizer.w(14),
                          ),
                        ),
                        SizedBox(height: sizer.h(19)),

                        // Pickup Info
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(AppSvg.pickUp, width: sizer.w(47)),
                            SizedBox(width: sizer.w(11)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,

                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      MyMontserratText(
                                        text: L10n.tr.pickUp,
                                        fontSize: sizer.w(14),
                                        fontWeight: FontWeight.w700,
                                        color: AppColor.textColor,
                                      ),
                                      StatusContainer(
                                        containerColor:
                                            OrderDetailUtils.isHighlightColor(
                                                  orderDetail
                                                      .pickupLocation
                                                      ?.status,
                                                )
                                                ? AppColor.texthighlight
                                                    .withAlpha(
                                                      (0.1 * 255).round(),
                                                    )
                                                : AppColor.greenText.withAlpha(
                                                  (0.1 * 255).round(),
                                                ),
                                        textColor:
                                            OrderDetailUtils.isHighlightColor(
                                                  orderDetail
                                                      .pickupLocation
                                                      ?.status,
                                                )
                                                ? AppColor.texthighlight
                                                : AppColor.greenText,
                                        title: OrderDetailUtils.getStatusTitle(
                                          orderDetail.pickupLocation?.status,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: sizer.w(4)),
                                  MyMontserratText(
                                    text:
                                        orderDetail.pickupLocation?.location ??
                                        '',
                                    color: AppColor.borderColor,
                                    fontWeight: FontWeight.w500,
                                    maxLines: 1,
                                    fontSize: sizer.w(12),
                                  ),
                                  SizedBox(height: sizer.h(1)),
                                  DeliveryDataFormatter(
                                    data: DeliveryDetailItemData(
                                      iconPath: AppSvg.pickUp,
                                      isPickUp: true,
                                      senderName:
                                          orderDetail.pickupLocation?.name ??
                                          '',
                                      phoneNumber:
                                          orderDetail
                                              .pickupLocation
                                              ?.phoneNumber ??
                                          '',
                                      pickupDate: TFormatter.getFormattedDate(
                                        DateTime.tryParse(
                                          orderDetail.pickupLocation?.date ??
                                              '',
                                        ),
                                      ),
                                      pickupTime:
                                          orderDetail.pickupLocation?.time ??
                                          '',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: sizer.h(9)),

                        // Drop-Off Info
                        ...(orderDetail.deliveryLocation ?? []).map((location) {
                          return Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: sizer.h(15),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppSvg.dropOff,
                                  width: sizer.w(47),
                                ),
                                SizedBox(width: sizer.w(11)),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,

                                        children: [
                                          MyMontserratText(
                                            text: L10n.tr.dropOff,
                                            fontSize: sizer.w(14),
                                            fontWeight: FontWeight.w700,
                                            color: AppColor.textColor,
                                          ),
                                          StatusContainer(
                                            containerColor:
                                                OrderDetailUtils.isHighlightColor(
                                                      location.status,
                                                    )
                                                    ? AppColor.texthighlight
                                                        .withAlpha(
                                                          (0.1 * 255).round(),
                                                        )
                                                    : AppColor.greenText
                                                        .withAlpha(
                                                          (0.1 * 255).round(),
                                                        ),
                                            textColor:
                                                OrderDetailUtils.isHighlightColor(
                                                      location.status,
                                                    )
                                                    ? AppColor.texthighlight
                                                    : AppColor.greenText,
                                            title:
                                                OrderDetailUtils.getStatusTitle(
                                                  location.status,
                                                ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: sizer.w(6)),
                                      MyMontserratText(
                                        text: location.location ?? '',
                                        color: AppColor.borderColor,
                                        fontWeight: FontWeight.w500,
                                        maxLines: 1,
                                        fontSize: sizer.w(12),
                                      ),

                                      DeliveryDataFormatter(
                                        data: DeliveryDetailItemData(
                                          iconPath: AppSvg.dropOff,
                                          isPickUp: false,
                                          receiverName: location.name ?? '',
                                          receiverNumber:
                                              location.phoneNumber ?? '',
                                          orderType: location.orderType ?? '',
                                          approximateWeight:
                                              "${location.approximateWeight} ${L10n.tr.kg}",
                                          dimensions:
                                              "${location.dimensions?.length?.toStringAsFixed(2)} X ${location.dimensions?.width?.toStringAsFixed(2)} X ${location.dimensions?.height?.toStringAsFixed(2)} ${L10n.tr.cm}",
                                          description:
                                              location.productDescription ?? '',
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ).animate().fade(delay: 100.ms).moveY(begin: 5, end: 0),
                SizedBox(height: sizer.w(21)),
                orderDetail.status == "completed"
                    ? InkWell(
                      onTap: () {
                        showCustomBottomSheet(
                          context,
                          onSendTap: () {
                            controller.submitFeedback(
                              context,
                              tripId: orderDetail.id ?? '',
                              userId: orderDetail.userId ?? '',
                            );
                          },
                          rating: controller.rating,
                          controller: controller.feedbackController,
                          isLoading: controller.isLoading,
                          onRatingUpdate: (value) {
                            controller.rating.value = value;
                          },
                        );
                      },
                      child: MyMontserratText(
                        text: L10n.tr.giveFeedback,
                        fontSize: sizer.w(16),
                        color: AppColor.greenText,
                        fontWeight: FontWeight.bold,
                        textDecoration: TextDecoration.underline,
                      ),
                    )
                    : SizedBox.shrink(),
                SizedBox(height: sizer.w(21)),

                // orderDetail.status == "completed"
                //     ? SizedBox.shrink()
                //     : Padding(
                //       padding: EdgeInsets.all(sizer.w(21)),
                //       child: SafeArea(
                //         child: ReusableButton2(
                //           onTap: () {},
                //           text:
                //               '${L10n.tr.pay} ${orderDetail.selectedBid?.finalAmount} ï·¼',
                //           textColor: AppColor.bgColor,
                //           borderRadius: 10,
                //         ),
                //       ),
                //     ).animate().fade(delay: 100.ms).moveY(begin: 5, end: 0),
              ],
            );
          }),
        ),
      ),
    );
  }
}
