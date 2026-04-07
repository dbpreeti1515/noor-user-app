import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/controller/trip_chat_screen_controller.dart';
import 'package:seer_app/utils/chat_widgets/chat_bubble.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/components/text/app_text.dart';

class CustomerTripChatScreen extends StatefulWidget {
  final String tripId;
  final String name;
  final String imageUrl;
  final bool completed;
  const CustomerTripChatScreen({
    required this.tripId,
    required this.name,
    required this.imageUrl,
    this.completed = false,
    super.key,
  });

  @override
  State<CustomerTripChatScreen> createState() => _CustomerTripChatScreenState();
}

class _CustomerTripChatScreenState extends State<CustomerTripChatScreen> {
  final TripChatScreenController controller = Get.put(
    TripChatScreenController(),
  );

  @override
  void dispose() {
    controller.closeSocket();
    super.dispose();
    Get.delete<TripChatScreenController>();
  }

  @override
  void initState() {
    super.initState();
    if (widget.tripId.isNotEmpty) {
      controller.getTripChat(tripId: widget.tripId);
      controller.initSocketAndJoin(widget.tripId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: widget.name,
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
                widget.imageUrl.isNotEmpty
                    ? Image.network(
                      widget.imageUrl,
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
      body: Column(
        children: [
          Obx(
            () =>
                controller.isLoading.value && controller.hasFetchedOnce.value
                    ? LinearProgressIndicator(
                      color: AppColor.greenText,
                      minHeight: 3,
                      backgroundColor: AppColor.greenText.withOpacity(0.1),
                    )
                    : const SizedBox.shrink(),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value &&
                  !controller.hasFetchedOnce.value) {
                return ListView.builder(
                  itemCount: 6,
                  itemBuilder:
                      (_, index) => AppShimerEffect.buildChatBubbleShimmer(
                        context,
                        isSender: index.isEven,
                      ),
                );
              }
              if (controller.messages.isEmpty) {
                return Center(
                  child: GestureDetector(
                    onTap: () {
                      controller.messagesController.text = L10n.tr.hi;
                      controller.sendTripChat(tripId: widget.tripId);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset(
                          AppJson.sayHi,
                          height: sizer.h(150),
                          width: sizer.w(150),
                        ),
                        RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontSize: sizer.w(18),
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(
                                text: "${L10n.tr.say} ",
                                style: GoogleFonts.montserrat(
                                  color: AppColor.sheltenGrey,
                                  fontSize: sizer.w(18),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(
                                text: "${L10n.tr.hi}ðŸ‘‹",
                                style: GoogleFonts.montserrat(
                                  color: AppColor.greenText,
                                  fontSize: sizer.w(18),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }
              return ListView.builder(
                controller: controller.scrollController,
                reverse: true,
                padding: EdgeInsets.only(bottom: sizer.h(9)),
                itemCount: controller.messages.length + 1,
                itemBuilder: (context, index) {
                  if (index == controller.messages.length) {
                    return SizedBox(height: sizer.h(10));
                  }
                  final msg = controller.messages[index];

                  final bool isSender =
                      msg.sender?.sId == controller.currentUserId.value;

                  return ChatBubble(
                    message: msg.message ?? "",
                    isSender: isSender,
                    senderName: msg.sender?.name,
                    time: TFormatter.timeAgo(msg.createdAt ?? ''),
                    profileImage: widget.imageUrl,
                  );
                },
              );
            }),
          ),
          widget.completed
              ? Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: sizer.h(15),
                  horizontal: sizer.w(20),
                ),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, -5),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Icon(
                        Icons.lock_outline,
                        size: sizer.w(20),
                        color: AppColor.sheltenGrey,
                      ),
                      SizedBox(width: sizer.w(3)),
                      Flexible(
                        child: MyMontserratText(
                          text: L10n.tr.tripCompletedChatStatus,
                          color: AppColor.sheltenGrey,
                          fontSize: sizer.w(13),
                          fontWeight: FontWeight.w500,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate().fade(duration: 300.ms).moveY(begin: 20, end: 0)
              : Container(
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
                          padding: EdgeInsets.symmetric(
                            horizontal: sizer.w(17),
                          ),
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
                          if (controller.messagesController.text
                              .trim()
                              .isNotEmpty) {
                            controller.sendTripChat(tripId: widget.tripId);
                            Future.delayed(
                              const Duration(milliseconds: 300),
                              () {
                                if (controller.scrollController.hasClients) {
                                  controller.scrollController.animateTo(
                                    0,
                                    duration: const Duration(milliseconds: 300),
                                    curve: Curves.easeOut,
                                  );
                                }
                              },
                            );
                          }
                        },
                        child: CircleAvatar(
                          backgroundColor: AppColor.greenText,
                          radius: sizer.w(26),
                          child: const Icon(
                            Icons.send,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
