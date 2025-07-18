import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/book_your_delivery/chatting_section/views/screens/chat_list_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/screens/delivery_dashboard.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/screens/bidding_screen.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/screens/order_screen.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/screens/market_dashboard.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/screens/market_category_screen.dart';
import 'package:seer_app/features/explore_market_place/market_chatting_section/views/screens/market_chatting_screen.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class BottomBarScreen extends StatelessWidget {
  // final BottomBarController controller = Get.put(BottomBarController());

  // // Tab items for different sections
  // final List<List<BottomNavigationBarItem>> sectionTabs = [
  //   // Delivery Section Tabs
  //   [
  //     BottomNavigationBarItem(
  //       icon: InkWell(
  //         onTap: () {
  //           // Navigate back to the common home screen
  //           Get.context!.go(AppRoutes.homescreen);
  //         },
  //         child: SvgPicture.asset(AppSvg.bottomIcon),
  //       ),
  //       label: '',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Obx(
  //         () => SvgPicture.asset(
  //           Get.find<BottomBarController>().selectedIndex.value == 1
  //               ? AppSvg.greenHome
  //               : AppSvg.blackHome,
  //         ),
  //       ),
  //       label: 'Home',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Obx(
  //         () => SvgPicture.asset(
  //           Get.find<BottomBarController>().selectedIndex.value == 2
  //               ? AppSvg.greenDelivery
  //               : AppSvg.blackDelivery,
  //         ),
  //       ),
  //       label: 'Delivery',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Obx(
  //         () => SvgPicture.asset(
  //           Get.find<BottomBarController>().selectedIndex.value == 3
  //               ? AppSvg.greenBidding
  //               : AppSvg.blackBidding,
  //         ),
  //       ),
  //       label: 'Bidding',
  //     ),
  //     BottomNavigationBarItem(
  //       icon: Obx(
  //         () => SvgPicture.asset(
  //           Get.find<BottomBarController>().selectedIndex.value == 4
  //               ? AppSvg.greenChat
  //               : AppSvg.blackChat,
  //         ),
  //       ),
  //       label: 'Chatting',
  //     ),
  //   ],
  //   // Marketplace Section Tabs
  //   [
  //     BottomNavigationBarItem(
  //       icon: SvgPicture.asset(AppSvg.bottomIcon),
  //       label: '',
  //     ),
  //     BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Home'),
  //     BottomNavigationBarItem(icon: Icon(Icons.discount), label: 'Category'),
  //     BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Chatting'),
  //   ],
  // ];

  // // Pages for each section
  // final List<List<Widget>> sectionPages = [
  //   // Delivery Section Pages
  //   [DeliveryDashboard(), OrderScreen(), BiddingScreen(), ChatListScreen()],
  //   // Marketplace Section Pages
  //   [MarketDashboard(), MarketCategoryScreen(), MarketChattingScreen()],
  // ];

  // @override
  // Widget build(BuildContext context) {
  //   return Obx(
  //     () => Scaffold(
  //       body:
  //           sectionPages[controller.sectionType.value][controller
  //               .selectedIndex
  //               .value],
  //       bottomNavigationBar: BottomNavigationBar(
  //         type: BottomNavigationBarType.fixed,
  //         backgroundColor: Colors.white,
  //         selectedItemColor: Colors.green,
  //         unselectedItemColor: Colors.grey,
  //         currentIndex: controller.selectedIndex.value,
  //         onTap: controller.changeIndex,
  //         items: sectionTabs[controller.sectionType.value],
  //       ),
  //     ),
  //   );
  // }

  final BottomBarController controller = Get.put(BottomBarController());

  final List<Widget> pages = [
    Text('Navigate'),
    DeliveryDashboard(),
    OrderScreen(),
    BiddingScreen(),
    ChatListScreen(),
  ];

  BottomBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Obx(
      () => Scaffold(
        body: pages[controller.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColor.greenText,
          unselectedItemColor: Colors.grey,
          currentIndex: controller.selectedIndex.value,
          onTap: controller.changeIndex,
          items: [
            BottomNavigationBarItem(
              icon: InkWell(
                onTap: () {
                  context.go(AppRoutes.homescreen);
                },
                child: SvgPicture.asset(
                  AppSvg.bottomIcon,
                  height: mq.width * .11,
                ),
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex == 1
                    ? AppSvg.greenHome
                    : AppSvg.blackHome,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex == 2
                    ? AppSvg.greenDelivery
                    : AppSvg.blackDelivery,
              ),
              label: 'Delivery',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex == 3
                    ? AppSvg.greenBidding
                    : AppSvg.blackBidding,
              ),
              label: 'Bidding',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex == 4
                    ? AppSvg.greenChat
                    : AppSvg.blackChat,
              ),
              label: 'Chatting',
            ),
          ],
        ),
      ),
    );
  }
}
