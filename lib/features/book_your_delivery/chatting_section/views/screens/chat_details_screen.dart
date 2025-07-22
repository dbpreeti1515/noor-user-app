import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/chatting_section/controller/chatting_details_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';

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
      body: SingleChildScrollView(
        child: Column(
          children: [
            CustomAppBar1(
              title: "Cameron williom",
              height: height,
              width: width,
              onBack: () => context.pop(),
            ),

            ChatBubble(message: "Hello", isSender: false, time: "10:30 AM"),
            ChatBubble(message: "Hello", isSender: true, time: "10:30 AM"),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom + height * 0.015,
            left: width * 0.04,
            right: width * 0.04,
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                  decoration: BoxDecoration(
                    color: AppColor.textfieldColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    style: TextStyle(
                      fontSize: width * 0.035,
                      color: AppColor.textBlackColor,
                    ),
                    decoration: InputDecoration(
                      hintText: 'Write your message here...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        color: Colors.grey,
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
                  // controller.sendMessage(textController.text);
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
    );
  }
}

class CustomAppBar1 extends StatelessWidget {
  final String title;
  final double height;
  final double width;
  final VoidCallback? onBack;

  const CustomAppBar1({
    super.key,
    required this.title,
    required this.height,
    required this.width,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(width * 0.05),
          bottomRight: Radius.circular(width * 0.05),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2)),
        ],
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            GestureDetector(
              onTap: onBack ?? () => context.pop(),
              child: Icon(
                Icons.arrow_back,
                color: AppColor.black,
                size: width * 0.06,
              ),
            ),
            SizedBox(width: width * 0.03),
            CircleAvatar(
              radius: width * 0.05,
              backgroundImage: AssetImage(AppImages.profileDummy),
            ),
            SizedBox(width: width * 0.03),
            MyMontserratText(
              text: title,
              fontSize: width * 0.045,
              fontWeight: FontWeight.w600,
              color: AppColor.black,
            ),
          ],
        ),
      ),
    );
  }
}

class ChatBubble extends StatelessWidget {
  final String message;
  final bool isSender;
  final String time;

  const ChatBubble({
    required this.message,
    required this.isSender,
    required this.time,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Align(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.01,
        ),
        margin: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: height * 0.01,
        ),
        constraints: BoxConstraints(maxWidth: width * 0.7),
        decoration: BoxDecoration(
          color:
              isSender
                  ? AppColor.greenText
                  : AppColor.textfieldColor.withValues(alpha: 0.3),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(isSender ? 14 : 0),
            topRight: Radius.circular(isSender ? 0 : 14),
            bottomLeft: Radius.circular(14),
            bottomRight: Radius.circular(14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: message,
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
              color: isSender ? Colors.white : Colors.black,
            ),
            SizedBox(height: 4),
            MyMontserratText(
              text: time,
              fontSize: width * 0.03,
              fontWeight: FontWeight.w500,
              color: AppColor.textfieldColor,
            ),
          ],
        ),
      ),
    );
  }
}
