import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/chatting_section/controller/chatting_details_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ChatDetailsScreen extends StatelessWidget {
  ChatDetailsScreen({super.key});
  final controller = Get.put(ChattingDetailsController());
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      resizeToAvoidBottomInset: true,
      appBar: SimpleAppbar(
        title: 'Cameron Williamson',
        leadingIcon: SvgPicture.asset(AppSvg.backbutton),
        profileIcon: CircleAvatar(
          radius: width * 0.05,
          backgroundImage: AssetImage(AppImages.profileDummy),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            reverse: true,
            padding: EdgeInsets.only(top: height * 0.01),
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
                SizedBox(height: height * .1),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Container(
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(width * 0.03),
                    topRight: Radius.circular(width * 0.03),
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
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                        decoration: BoxDecoration(
                          color: AppColor.textfieldColor.withAlpha(
                            (.1 * 255).round(),
                          ),
                          borderRadius: BorderRadius.circular(width * 0.03),
                          border: Border.all(
                            width: width * .0002,
                            color: AppColor.textBlackColor,
                          ),
                        ),
                        child: TextField(
                          controller: textController,
                          style: TextStyle(
                            fontSize: width * 0.035,
                            color: AppColor.textBlackColor,
                          ),
                          decoration: InputDecoration(
                            hintText: 'Write your message here...',
                            border: InputBorder.none,
                            hintStyle: TextStyle(
                              color: AppColor.textGreyColor,
                              fontSize: width * 0.035,
                            ),
                          ),
                          cursorColor: AppColor.greenText,
                        ),
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    GestureDetector(
                      onTap: () {
                        textController.clear();
                      },
                      child: CircleAvatar(
                        backgroundColor: AppColor.greenText,
                        radius: width * 0.06,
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

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;
  final String? senderName;
  final String? profileImage;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    this.senderName,
    this.profileImage,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: height * 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: width * 0.04),
              child: MyMontserratText(
                text: 'You',
                fontSize: width * 0.035,
                fontWeight: FontWeight.w500,
                color: AppColor.textGreyColor,
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                margin: EdgeInsets.symmetric(horizontal: width * 0.04),
                constraints: BoxConstraints(maxWidth: width * 0.78),
                decoration: BoxDecoration(
                  color: AppColor.greenText,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(14),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    MyMontserratText(
                      text: message,
                      fontSize: width * 0.037,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                      maxLines: 100,
                    ),
                    SizedBox(height: width * .01),
                    MyMontserratText(
                      text: time,
                      fontSize: width * 0.03,
                      fontWeight: FontWeight.w500,
                      color: AppColor.chatSenderTimes,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          vertical: height * 0.01,
          horizontal: width * 0.04,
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
                        width: width * 0.1,
                        height: width * 0.1,
                      ),
            ),
            SizedBox(width: width * 0.02),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyMontserratText(
                    text: senderName ?? 'Unknown',
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    color: AppColor.textGreyColor,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.04,
                      vertical: height * 0.01,
                    ),
                    margin: EdgeInsets.only(top: height * 0.005),
                    decoration: BoxDecoration(
                      color: AppColor.chatContainer,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(width * 0.03),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        MyMontserratText(
                          text: message,
                          fontSize: width * 0.037,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                          maxLines: 100,
                        ),
                        SizedBox(height: width * .02),
                        MyMontserratText(
                          text: time,
                          fontSize: width * 0.03,
                          fontWeight: FontWeight.w500,
                          color: AppColor.chatTime,
                        ),
                      ],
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
