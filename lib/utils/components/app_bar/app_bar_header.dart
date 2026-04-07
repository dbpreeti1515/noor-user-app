import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/instance_manager.dart';
import 'package:seer_app/features/customer_app/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class AppBarHeader extends StatelessWidget {
  final String? imageUrl;
  final String? driverName;
  final String? phoneNumber;
  final void Function()? notificationTap;
  const AppBarHeader({
    super.key,
    this.imageUrl,
    this.driverName,
    this.phoneNumber,
    this.notificationTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  final controller = Get.find<CustomerBottomBarController>();
                  controller.changeIndex(3);
                },
                child: Container(
                  width: sizer.h(60),
                  height: sizer.h(60),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.borderColor),
                  ),
                  child: ClipOval(
                    child:
                        imageUrl != null
                            ? Image.network(
                              imageUrl!,
                              fit: BoxFit.cover,
                              width: sizer.h(60),
                              height: sizer.h(60),
                              loadingBuilder: (
                                context,
                                child,
                                loadingProgress,
                              ) {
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
                              errorBuilder: (context, error, stackTrace) {
                                return SvgPicture.asset(
                                  AppSvg.profileLogo,
                                  fit: BoxFit.scaleDown,
                                );
                              },
                            )
                            : SvgPicture.asset(
                              AppSvg.profileLogo,
                              fit: BoxFit.scaleDown,
                            ),
                  ),
                ),
              ),
              SizedBox(width: sizer.w(12.9)),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: driverName ?? '',
                      color: AppColor.shelterBlack,
                      fontSize: sizer.w(15.91),
                      fontWeight: FontWeight.w600,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: sizer.h(10)),
                    MyMontserratText(
                      text: phoneNumber ?? '',
                      color: AppColor.shelterBlack,
                      fontSize: sizer.w(13.76),
                      fontWeight: FontWeight.w400,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        InkWell(
          onTap: notificationTap,
          child: Container(
            width: sizer.w(51.6),
            height: sizer.w(51.6),
            decoration: BoxDecoration(
              color: AppColor.greenText.withAlpha((.1 * 255).round()),
              borderRadius: BorderRadius.circular(sizer.w(430)),
            ),
            child: SvgPicture.asset(AppSvg.notification, fit: BoxFit.scaleDown),
          ),
        ),
      ],
    );
  }
}
