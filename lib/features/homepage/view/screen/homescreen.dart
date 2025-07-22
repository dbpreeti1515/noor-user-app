import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/homepage/view/widgets/custom_containers.dart';
import 'package:seer_app/utils/components/appbar/transparent_appbar.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: TransparentAppBar(
        currentLocation: 'Location Not Found',
        profileTap: () {
          context.pushNamed(RouteConstants.profile);
        },
        notificationTap: () {
          context.pushNamed(RouteConstants.emptyNotifications);
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: mq.width * 0.05,
          vertical: mq.height * 0.03,
        ),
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
                title: AppStrings.bookYour,
                title2: AppStrings.delivery,
              ),

              CustomContainer(
                onTap: () {
                  context.go(AppRoutes.marketBottomBar);
                  // Get.find<BottomBarController>().changeSection(
                  //   1,
                  // ); // Marketplace
                  // GoRouter.of(context).go(RouteConstants.bottomBar);
                },
                title: AppStrings.explore,
                title2: AppStrings.marketPlace,
              ),
              CustomContainer(
                onTap: () {
                  // context.go(AppRoutes.sellerBottomBar);
                  context.go(AppRoutes.sellerScreen);
                },
                title: AppStrings.join,
                title2: AppStrings.asASeller,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(mq.width * 0.04),
                  color: AppColor.borderColor.withAlpha((0.2 * 255).round()),
                ),
                alignment: Alignment.center,
                height: mq.height * 0.050,
                child: Text(
                  AppStrings.startSellingToday,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: mq.height * .015,
                    color: AppColor.borderColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
