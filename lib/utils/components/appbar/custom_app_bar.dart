import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class CustomAppBar extends StatelessWidget {
  final String title;
  final double height;
  final double width;
  final VoidCallback? onBack;

  const CustomAppBar({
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
        horizontal: width * 0.05,
        vertical: height * 0.03,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.05),
          Row(
            children: [
              GestureDetector(
                onTap: onBack ?? () => context.pop(),
                child: Icon(
                  Icons.arrow_back,
                  color: AppColor.black,
                  size: width * 0.06,
                ),
              ),
              SizedBox(width: width * 0.04),
              MyMontserratText(
                text: title,
                fontSize: width * 0.05,
                fontWeight: FontWeight.w600,
                color: AppColor.black,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
