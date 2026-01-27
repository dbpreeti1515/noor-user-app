import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/image_sliding.dart';
import 'package:seer_app/features/homepage/view/widgets/custom_containers.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import '../../../../../utils/components/appbar/transparent_appBar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: TransparentAppBar(
        currentLocation: L10n.tr.locationNotFound,
        profileTap: () {
          context.pushNamed(RouteConstants.profile);
        },
        notificationTap: () {
          context.pushNamed(RouteConstants.emptyNotifications);
        },
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppSizer.width * 0.05,
          vertical: AppSizer.height * 0.03,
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
              CustomContainer(
                onTap: () {
                  context.go(AppRoutes.sellerScreen);
                },
                title: L10n.tr.joinAsA,
                title2: L10n.tr.seller,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(mq.width * 0.023),
                  color: AppColor.borderColor.withAlpha((0.2 * 255).round()),
                ),
                alignment: Alignment.center,
                height: AppSizer.height * 0.050,
                child: MyMontserratText(
                  text: L10n.tr.joinSellerTitle,
                  maxLines: 1,
                  color: AppColor.textGrey,
                  fontSize: AppSizer.width * .028,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: mq.height * 0.02),
              SizedBox(height: mq.height * 0.22, child: ImageSliding()),
            ],
          ),
        ),
      ),
    );
  }
}
