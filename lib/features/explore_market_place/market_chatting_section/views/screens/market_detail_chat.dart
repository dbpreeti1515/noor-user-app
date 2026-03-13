import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/controller/market_detail_chat_controller.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/models/market_chat_model.dart';
import 'package:seer_app/utils/chat_widgets/chat_bubble.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/formatters/formatter.dart';

class MarketDetailChatScreen extends StatefulWidget {
  final MarketChatListModel? chatData;
  const MarketDetailChatScreen({this.chatData, super.key});

  @override
  State<MarketDetailChatScreen> createState() => _MarketDetailChatScreenState();
}

class _MarketDetailChatScreenState extends State<MarketDetailChatScreen> {
  final ChattingDetailsController controller = Get.put(
    ChattingDetailsController(),
  );

  @override
  void initState() {
    super.initState();
    if (widget.chatData?.sId != null) {
      controller.getAllMessages(widget.chatData!.sId!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: widget.chatData?.chatPartner?.name ?? '',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
        profileIcon: Container(
          width: sizer.w(52),
          height: sizer.w(52),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 1, color: AppColor.borderColor),
          ),
          clipBehavior: Clip.antiAlias,
          child: ClipOval(
            child:
                widget.chatData?.chatPartner?.profilePicture != null
                    ? Image.network(
                      widget.chatData?.chatPartner?.profilePicture ?? '',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Padding(
                          padding: EdgeInsets.all(sizer.w(8)),
                          child: SvgPicture.asset(
                            AppSvg.profileLogo,
                            colorFilter: ColorFilter.mode(
                              AppColor.borderColor,
                              BlendMode.srcIn,
                            ),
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
                                  loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                            ),
                          ),
                        );
                      },
                    )
                    : SvgPicture.asset(
                      AppSvg.profileLogo,
                      fit: BoxFit.scaleDown,
                      height: sizer.h(40),
                    ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Obx(() {
            if (controller.isLoading.value) {
              return AppShimerEffect.buildchatListShimmer(context);
            }
            if (controller.messages.isEmpty) {
              return Center(
                child: MyMontserratText(
                  text: L10n.tr.noMessagesYet,
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
              );
            }
            return SingleChildScrollView(
              reverse: true,
              padding: EdgeInsets.only(top: sizer.h(9)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...controller.messages.map((msg) {
                    final bool isSender =
                        msg.sender?.sId == controller.currentUserId.value;

                    return ChatBubble(
                      message: msg.content ?? "",
                      isSender: isSender,
                      senderName: msg.sender?.name,
                      time: TFormatter.timeAgo(msg.createdAt ?? ''),
                      productDetails:
                          msg.productDetails != null
                              ? ProductInquiryDetails(
                                productId: msg.productDetails?.productId ?? "",
                                productName:
                                    msg.productDetails?.productName ?? "",
                                productPrice:
                                    msg.productDetails?.productPrice
                                        ?.toString() ??
                                    "",
                                productImage:
                                    msg.productDetails?.productImage ?? "",
                              )
                              : null,
                    );
                  }),
                  SizedBox(height: sizer.h(10)),
                ],
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(sizer.w(13)),
            topRight: Radius.circular(sizer.w(13)),
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColor.sheltenGrey,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(17),
          vertical: sizer.h(9),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                  decoration: BoxDecoration(
                    color: AppColor.textfieldColor.withAlpha(
                      (.1 * 255).round(),
                    ),
                    borderRadius: BorderRadius.circular(sizer.w(13)),
                    border: Border.all(
                      width: sizer.w(0.1),
                      color: AppColor.textBlackColor,
                    ),
                  ),
                  child: TextField(
                    controller: controller.messagesController,
                    style: TextStyle(
                      fontSize: sizer.w(15),
                      color: AppColor.textBlackColor,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Write your message here...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: AppColor.textGreyColor,
                        fontSize: sizer.w(15),
                      ),
                    ),
                    cursorColor: AppColor.greenText,
                  ),
                ),
              ),
              SizedBox(width: sizer.w(13)),
              GestureDetector(
                onTap: () {
                  controller.messagesController.clear();
                },
                child: CircleAvatar(
                  backgroundColor: AppColor.greenText,
                  radius: sizer.w(26),
                  child: const Icon(Icons.send, color: Colors.white, size: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
