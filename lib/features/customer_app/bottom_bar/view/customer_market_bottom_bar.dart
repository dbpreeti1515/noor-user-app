import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/views/screens/market_chat_list.dart';
import 'package:seer_app/features/customer_app/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/screens/market_dashboard.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/screens/market_category_screen.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CustomerMarketBottomBar extends StatelessWidget {
  CustomerMarketBottomBar({super.key});

  final CustomerBottomBarController controller = Get.put(
    CustomerBottomBarController(),
  );

  final List<Widget> pages = [
    MarketDashboard(),
    MarketCategoryScreen(),
    MarketChatListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final AppSizer appSizer = AppSizer(context);
    return Obx(
      () => Theme(
        data: Theme.of(context).copyWith(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          splashFactory: NoSplash.splashFactory,
        ),
        child: Scaffold(
          body:
              controller.selectedIndex.value >= 1 &&
                      controller.selectedIndex.value <= pages.length
                  ? pages[controller.selectedIndex.value - 1]
                  : Center(child: Text(L10n.tr.invalidTabIndex)),

          bottomNavigationBar: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.grey.shade300, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(appSizer.w(24)),
                topRight: Radius.circular(appSizer.w(24)),
              ),
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,

                backgroundColor: Colors.white,
                selectedItemColor: AppColor.greenText,
                unselectedItemColor: Colors.grey,
                currentIndex: controller.selectedIndex.value,

                onTap: (index) {
                  if (index == 0) {
                    context.goNamed(RouteConstants.customerhomescreen);
                    controller.changeIndex(1);
                  } else {
                    controller.changeIndex(index);
                  }
                },
                items: [
                  BottomNavigationBarItem(
                    icon: Padding(
                      padding: EdgeInsets.only(
                        top: appSizer.h(10),
                        left: appSizer.w(10),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            AppSvg.bottomIcon,
                            height: appSizer.w(18),
                          ),
                          SizedBox(height: appSizer.h(4)),
                          SvgPicture.asset(
                            AppSvg.appLogo,
                            height: appSizer.w(11),
                          ),
                        ],
                      ),
                    ),
                    label: '',
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 1
                          ? AppSvg.greenHome
                          : AppSvg.blackHome,
                    ),
                    label: L10n.tr.home,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 2
                          ? AppSvg.greenCategory
                          : AppSvg.blackCategory,
                    ),
                    label: L10n.tr.categories,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 3
                          ? AppSvg.greenChat
                          : AppSvg.blackChat,
                    ),
                    label: L10n.tr.chatting,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
