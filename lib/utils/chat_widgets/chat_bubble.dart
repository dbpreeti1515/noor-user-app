import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ProductInquiryDetails {
  final String productId;
  final String productName;
  final String productPrice;
  final String productImage;

  ProductInquiryDetails({
    required this.productId,
    required this.productName,
    required this.productPrice,
    required this.productImage,
  });
}

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;
  final String? senderName;
  final String? profileImage;
  final ProductInquiryDetails? productDetails;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    this.senderName,
    this.profileImage,
    this.productDetails,
    super.key,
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
              padding: EdgeInsets.only(right: sizer.w(17)),
              child: MyMontserratText(
                text: L10n.tr.you,
                fontSize: sizer.w(15),
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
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
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                      bottomRight: Radius.circular(14),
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
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(12),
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
                                      child: CircularProgressIndicator(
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
                                borderRadius: const BorderRadius.vertical(
                                  bottom: Radius.circular(12),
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
              child:
                  profileImage != null
                      ? ClipOval(
                        child: Image.asset(profileImage!, fit: BoxFit.cover),
                      )
                      : SvgPicture.asset(
                        AppSvg.dummyNoProfile,
                        width: sizer.w(43),
                        height: sizer.w(43),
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
                  IntrinsicWidth(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: sizer.w(17),
                        vertical: sizer.h(9),
                      ),
                      margin: EdgeInsets.only(top: sizer.h(5)),
                      decoration: BoxDecoration(
                        color: AppColor.chatContainer,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(sizer.w(13)),
                          bottomRight: Radius.circular(sizer.w(13)),
                          topRight: Radius.circular(sizer.w(13)),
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
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(12),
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
                                          child: CircularProgressIndicator(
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
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.all(sizer.w(8)),
                                  width: sizer.w(280),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.vertical(
                                      bottom: Radius.circular(12),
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
                ],
              ),
            ),
          ],
        ),
      );
    }
  }
}
