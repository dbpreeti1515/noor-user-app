import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/controller/market_detail_chat_controller.dart';
import 'package:seer_app/utils/chat_widgets/chat_bubble.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SellerChatDetailsScreen extends StatelessWidget {
  SellerChatDetailsScreen({super.key});
  final controller = Get.put(ChattingDetailsController());
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: 'Cameron Williamson',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
        profileIcon: CircleAvatar(
          radius: sizer.w(21),
          backgroundImage: AssetImage(AppImages.profileDummy),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            reverse: true,
            padding: EdgeInsets.only(top: sizer.h(9)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ChatBubble(
                  message:
                      "Hi, I’ve booked a delivery for my furniture from my home to the office. Can you confirm when you’ll be arriving?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Hello! Sure! I’ve received your delivery request. I’ll be arriving at your location in about 30 minutes.",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.profileDummy,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Great! Can you please ensure the items are packed carefully? One of them is fragile.",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                ChatBubble(
                  message:
                      "Of course, I will handle everything with care. I’ll check the fragile items and make sure they’re packed",
                  isSender: false,
                  senderName: "Cameron Williamson",
                  profileImage: AppImages.profileDummy,
                  time: "Friday 5:55pm",
                ),
                ChatBubble(
                  message:
                      "Thank you! Also, the pickup address is 416 Maple St., and the drop-off is at 221 Oak St., right?",
                  isSender: true,
                  time: "Friday 5:50pm",
                ),
                SizedBox(height: sizer.h(93)),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(sizer.w(13)),
                  topRight: Radius.circular(sizer.w(13)),
                ),
                boxShadow: [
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
                          controller: textController,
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
                        textController.clear();
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColor.greenText,
                        radius: sizer.w(26),
                        child: Icon(Icons.send, color: Colors.white, size: 20),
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
  }
}
