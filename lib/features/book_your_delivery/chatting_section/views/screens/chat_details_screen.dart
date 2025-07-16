import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';

class ChatDetailsScreen extends StatelessWidget {
  const ChatDetailsScreen({super.key});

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
              CircleAvatar(
                backgroundColor: AppColor.greenText,
                radius: width * 0.06,
                child: Icon(Icons.send, color: Colors.white, size: 20),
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
