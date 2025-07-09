import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/section_13/controllers/vehicle_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class CustomContainer extends StatelessWidget {
  final String? title;
  final String? title2;
  final double? height;
  final void Function()? onTap;
  const CustomContainer({
    super.key,
    this.title,
    this.title2,
    this.onTap,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.sizeOf(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10.0),
        height: height ?? mq.height * .075,
        decoration: BoxDecoration(
          border: Border.all(width: 1, color: AppColor.borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            RichText(
              text: TextSpan(
                style: TextStyle(
                  fontSize: mq.height * .025,
                  fontWeight: FontWeight.bold,
                ),
                children: [
                  TextSpan(
                    text: '${title.toString()} ',
                    style: TextStyle(color: Colors.black),
                  ),
                  TextSpan(
                    text: title2.toString(),
                    style: TextStyle(color: Colors.green),
                  ),
                ],
              ),
            ),
            Container(
              height: mq.height * .1,
              width: mq.width * .1,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                color: AppColor.bgIcon,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_forward,
                color: AppColor.textColor,
                size: mq.width * .06,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleContainer extends StatelessWidget {
  final int index;
  final String title;
  final String image;

  VehicleContainer({
    super.key,
    required this.index,
    required this.title,
    required this.image,
  });

  final VehicleController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () {
          controller.selectedIndex.value = index;
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColor.bgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? Colors.green : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Container(
                height: mq.height * .13,
                width: double.infinity,
                padding: EdgeInsets.all(mq.width * .05),
                decoration: BoxDecoration(
                  color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset(image),
              ),
              SizedBox(height: mq.height * 0.015),
              MyMontserratText(
                text: title,
                fontSize: mq.width * 0.035,
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
            ],
          ),
        ),
      );
    });
  }
}

// import 'package:desa/utils/constants/resuable_box_decoration.dart';
// import 'package:flutter/material.dart';
// import 'package:desa/utils/constants/app_colors.dart';

// class CustomContainer extends StatelessWidget {
//   final double? width;
//   final double? height;
//   final Widget child;
//   final EdgeInsets? padding;
//   final EdgeInsets? margin;
//   final Color? color;

//   const CustomContainer({
//     super.key,
//     this.width,
//     this.height,
//     required this.child,
//     this.padding,
//     this.margin,
//     this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: width ?? MediaQuery.of(context).size.width * 0.95,
//       // default width if not provided
//       // height: height ?? MediaQuery.of(context).size.height * 0.2,
//       // default height if not provided
//       padding: padding,
//       margin: margin,
//       decoration: ReusableDecoration.reusableBoxDecoration(color: color,context: context),
//       // decoration: BoxDecoration(
//       //   color: color ?? AppColor.baseWhiteColor,
//       //   // default color if not provided
//       //   borderRadius: BorderRadius.circular(
//       //       (width ?? MediaQuery.of(context).size.width) * 0.025),
//       //   boxShadow: [
//       //     BoxShadow(
//       //       color: Colors.grey.withOpacity(0.3),
//       //       spreadRadius: 0.5,
//       //       blurRadius: 0.5,
//       //       offset: Offset(0, 0),
//       //     ),
//       //   ],
//       //
//       // ),
//       child: child,
//     );
//   }
// }
