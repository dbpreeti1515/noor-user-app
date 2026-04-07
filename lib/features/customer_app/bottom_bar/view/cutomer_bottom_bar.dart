import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/customer_app/bottom_bar/controller/bottom_bar_controller.dart';
// import 'package:seer_app/features/customer_app/book_your_delivery/chatting_section/views/screens/chat_list_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/screens/delivery_dashboard.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/views/screens/bidding_screen.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/views/screens/order_screen.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CustomerBottomBarScreen extends StatelessWidget {
  final CustomerBottomBarController controller = Get.put(
    CustomerBottomBarController(),
  );
  final DeliveryDashboardController deliveryController = Get.put(
    DeliveryDashboardController(),
  );
  final BiddingController biddingController = Get.put(BiddingController());

  final List<Widget> pages = [
    DeliveryDashboard(),
    OrderScreen(),
    BiddingScreen(),
  ];

  CustomerBottomBarScreen({super.key});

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
          body: pages[controller.selectedIndex.value - 1],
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
                    context.goNamed(RouteConstants.customerHomeScreen);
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
                          ? AppSvg.greenDelivery
                          : AppSvg.blackDelivery,
                    ),
                    label: L10n.tr.delivery,
                  ),
                  BottomNavigationBarItem(
                    icon: SvgPicture.asset(
                      controller.selectedIndex.value == 3
                          ? AppSvg.greenBidding
                          : AppSvg.blackBidding,
                    ),
                    label: L10n.tr.bidding,
                  ),
                  // BottomNavigationBarItem(
                  //   icon: SvgPicture.asset(
                  //     controller.selectedIndex.value == 4
                  //         ? AppSvg.greenChat
                  //         : AppSvg.blackChat,
                  //   ),
                  //   label: L10n.tr.chatting,
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
