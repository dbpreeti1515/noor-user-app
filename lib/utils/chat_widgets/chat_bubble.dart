import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/models/get_all_messages.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;
  final String? senderName;
  final String? profileImage;
  final ProductDetails? productDetails;
  final Function()? productTap;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    this.senderName,
    this.profileImage,
    this.productDetails,
    super.key,
    this.productTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.h(9)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(end: sizer.w(17)),
              child: MyMontserratText(
                text: L10n.tr.you,
                fontSize: sizer.w(15),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: IntrinsicWidth(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(8),
                    vertical: sizer.h(8),
                  ),
                  margin: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                  constraints: BoxConstraints(maxWidth: sizer.w(335)),
                  decoration: BoxDecoration(
                    color: AppColor.greenText.withValues(alpha: 0.95),
                    borderRadius: BorderRadiusDirectional.only(
                      topStart: Radius.circular(sizer.w(12)),
                      bottomStart: Radius.circular(sizer.w(12)),
                      bottomEnd: Radius.circular(sizer.w(12)),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (productDetails != null) ...[
                        GestureDetector(
                          onTap: productTap,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: sizer.w(280),
                                height: sizer.h(200),
                                child: ClipRRect(
                                  borderRadius: BorderRadiusDirectional.only(
                                    topStart: Radius.circular(sizer.w(12)),
                                  ),
                                  child: Image.network(
                                    productDetails?.productImage ?? '',
                                    height: sizer.h(200),
                                    width: sizer.w(280),
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        color: AppColor.white,
                                        child: SvgPicture.asset(
                                          AppSvg.noProduct,
                                          fit: BoxFit.scaleDown,
                                        ),
                                      );
                                    },
                                    loadingBuilder: (
                                      context,
                                      child,
                                      loadingProgress,
                                    ) {
                                      if (loadingProgress == null) return child;
                                      return Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: sizer.w(52),
                                              height: sizer.w(52),
                                              padding: EdgeInsets.all(
                                                sizer.w(10),
                                              ),
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(100),
                                              ),
                                              child: CircularProgressIndicator(
                                                strokeWidth: 1.5,
                                                color: AppColor.containerColor2,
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
                                            MyMontserratText(
                                              text:
                                                  "${(loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1) * 100).toStringAsFixed(0)}%",
                                              fontSize: sizer.w(14),
                                              fontWeight: FontWeight.w500,
                                              color: AppColor.containerColor2,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Container(
                                padding: EdgeInsets.all(sizer.w(8)),
                                width: sizer.w(280),
                                decoration: BoxDecoration(
                                  color: AppColor.greenText,
                                  borderRadius: BorderRadiusDirectional.only(
                                    bottomStart: Radius.circular(sizer.w(12)),
                                    bottomEnd: Radius.circular(sizer.w(12)),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyMontserratText(
                                      text:
                                          "${L10n.tr.productID} : ${productDetails!.productId}",
                                      fontSize: sizer.w(12),
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.white,
                                    ),
                                    MyMontserratText(
                                      text:
                                          "${L10n.tr.productName} : ${productDetails!.productName}",
                                      fontSize: sizer.w(12),
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.white,
                                    ),
                                    MyMontserratText(
                                      text:
                                          "${L10n.tr.productPrice} : \$${productDetails!.productPrice}",
                                      fontSize: sizer.w(12),
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.white,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: sizer.h(8)),
                      ],
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sizer.w(8)),
                        child: MyMontserratText(
                          text: message,
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          maxLines: 100,
                        ),
                      ),
                      SizedBox(height: sizer.w(4)),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sizer.w(8)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            MyMontserratText(
                              text: time,
                              fontSize: sizer.w(11),
                              fontWeight: FontWeight.w500,
                              color: AppColor.chatSenderTimes,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: sizer.h(9),
          horizontal: sizer.w(17),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: Colors.transparent,
              child: Container(
                width: sizer.w(43),
                height: sizer.w(43),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.chatContainer),
                ),
                child:
                    profileImage != null
                        ? ClipOval(
                          child: Image.network(
                            profileImage!,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Padding(
                                padding: EdgeInsets.all(sizer.w(8)),
                                child: SvgPicture.asset(
                                  AppSvg.dummyNoProfile,
                                  fit: BoxFit.contain,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }

                              return Center(
                                child: Container(
                                  width: sizer.w(52),
                                  height: sizer.w(52),
                                  padding: EdgeInsets.all(sizer.w(10)),
                                  decoration: BoxDecoration(
                                    color: Colors.transparent,
                                    borderRadius: BorderRadius.circular(100),
                                  ),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 1.5,
                                    color: AppColor.containerColor2,
                                    value:
                                        loadingProgress.expectedTotalBytes !=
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
                          ),
                        )
                        : Padding(
                          padding: EdgeInsets.all(sizer.w(8)),
                          child: SvgPicture.asset(
                            AppSvg.dummyNoProfile,
                            fit: BoxFit.contain,
                          ),
                        ),
              ),
            ),
            SizedBox(width: sizer.w(9)),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text: senderName ?? 'Unknown',
                    fontSize: sizer.w(15),
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: IntrinsicWidth(
                      child: Container(
                        padding: EdgeInsets.all(sizer.w(8)),
                        margin: EdgeInsets.only(top: sizer.h(5)),
                        constraints: BoxConstraints(maxWidth: sizer.w(335)),
                        decoration: BoxDecoration(
                          color: AppColor.chatContainer,
                          border: Border.all(
                            color: AppColor.chatContainer.withValues(
                              alpha: 0.3,
                            ),
                            width: 0.5,
                          ),
                          borderRadius: BorderRadiusDirectional.only(
                            bottomStart: Radius.circular(sizer.w(12)),
                            bottomEnd: Radius.circular(sizer.w(12)),
                            topEnd: Radius.circular(sizer.w(12)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (productDetails != null) ...[
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: sizer.w(280),
                                    height: sizer.h(200),
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadiusDirectional.only(
                                            topEnd: Radius.circular(
                                              sizer.w(12),
                                            ),
                                          ),
                                      child: Image.network(
                                        productDetails?.productImage ?? '',
                                        height: sizer.h(200),
                                        width: sizer.w(280),
                                        fit: BoxFit.cover,
                                        errorBuilder: (
                                          context,
                                          error,
                                          stackTrace,
                                        ) {
                                          return Container(
                                            color: AppColor.white,
                                            child: SvgPicture.asset(
                                              AppSvg.noProduct,
                                              fit: BoxFit.scaleDown,
                                            ),
                                          );
                                        },
                                        loadingBuilder: (
                                          context,
                                          child,
                                          loadingProgress,
                                        ) {
                                          if (loadingProgress == null) {
                                            return child;
                                          }
                                          return Center(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Container(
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
                                                MyMontserratText(
                                                  text:
                                                      "${(loadingProgress.cumulativeBytesLoaded / (loadingProgress.expectedTotalBytes ?? 1) * 100).toStringAsFixed(0)}%",
                                                  fontSize: sizer.w(14),
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      AppColor.containerColor2,
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                  Container(
                                    padding: EdgeInsets.all(sizer.w(8)),
                                    width: sizer.w(280),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius:
                                          BorderRadiusDirectional.only(
                                            bottomStart: Radius.circular(
                                              sizer.w(12),
                                            ),
                                            bottomEnd: Radius.circular(
                                              sizer.w(12),
                                            ),
                                          ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text:
                                              "${L10n.tr.productID} : ${productDetails!.productId}",
                                          fontSize: sizer.w(12),
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        MyMontserratText(
                                          text:
                                              "${L10n.tr.productName} : ${productDetails!.productName}",
                                          fontSize: sizer.w(12),
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                        MyMontserratText(
                                          text:
                                              "${L10n.tr.productPrice} : \$${productDetails!.productPrice}",
                                          fontSize: sizer.w(12),
                                          fontWeight: FontWeight.w500,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: sizer.h(8)),
                                ],
                              ),
                            ],
                            MyMontserratText(
                              text: message,
                              fontSize: sizer.w(16),
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                              maxLines: 100,
                            ),
                            SizedBox(height: sizer.w(9)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                MyMontserratText(
                                  text: time,
                                  fontSize: sizer.w(13),
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.chatTime,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
