import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/image_sliding.dart';
import 'package:seer_app/features/homepage/view/widgets/custom_containers.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import '../../../../utils/components/appbar/transparent_app_bar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(CurrentUserController());
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: TransparentAppBar(
          iconColor: AppColor.shelterBlack,
          profileTap: () {
            context.pushNamed(RouteConstants.profile);
          },
          notificationTap: () {
            context.pushNamed(RouteConstants.emptyNotifications);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.h(28),
        ),
        child: SafeArea(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImages.bgImage),
                alignment: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              spacing: 15,
              children: [
                CustomContainer(
                  onTap: () {
                    context.go(AppRoutes.bottomBar);
                  },
                  title: L10n.tr.bookYour,
                  title2: L10n.tr.delivery,
                ),

                CustomContainer(
                  onTap: () {
                    context.go(AppRoutes.marketBottomBar);
                  },
                  title: L10n.tr.explore,
                  title2: L10n.tr.marketPlace,
                ),
                Obx(() {
                  return CustomContainer(
                    onTap:
                        controller.isLoading.value == true
                            ? () {}
                            : () {
                              controller.userModel.value?.isSeller == true
                                  ? context.pushNamed(
                                    RouteConstants.sellerBottomBar,
                                  )
                                  : context.pushNamed(
                                    RouteConstants.sellerScreen,
                                  );
                            },
                    title: L10n.tr.joinAsA,
                    title2: L10n.tr.seller,
                  );
                }),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                    color: AppColor.borderColor.withAlpha((0.2 * 255).round()),
                  ),
                  padding: EdgeInsets.symmetric(
                    vertical: sizer.h(10),
                    horizontal: sizer.w(4),
                  ),
                  alignment: Alignment.center,
                  child: MyMontserratText(
                    text: L10n.tr.joinSellerTitle,
                    color: AppColor.textGrey,
                    fontSize: sizer.w(12),
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(height: sizer.h(19)),
                SizedBox(
                  height: sizer.h(205),
                  child: ImageSliding(tag: 'home_slider'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
