import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/chatting_section/views/screens/chat_list_screen.dart';
import 'package:seer_app/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/screens/market_dashboard.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/screens/market_category_screen.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketBottomBar extends StatelessWidget {
  MarketBottomBar({super.key});

  final BottomBarController controller = Get.put(BottomBarController());

  final List<Widget> pages = [
    MarketDashboard(),
    MarketCategoryScreen(),
    ChatListScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return Obx(
      () => Scaffold(
        body:
            controller.selectedIndex.value >= 1 &&
                    controller.selectedIndex.value <= pages.length
                ? pages[controller.selectedIndex.value - 1]
                : Center(child: Text("Invalid tab index")),

        bottomNavigationBar: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: AppColor.greenText,
          unselectedItemColor: Colors.grey,
          currentIndex: controller.selectedIndex.value,
          onTap: (index) {
            if (index == 0) {
              context.go(AppRoutes.homescreen);
              controller.changeIndex(1);
            } else {
              controller.changeIndex(index);
            }
          },
          items: [
            BottomNavigationBarItem(
              icon: SvgPicture.asset(AppSvg.bottomIcon, height: mq.width * .11),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex.value == 1
                    ? AppSvg.greenHome
                    : AppSvg.blackHome,
              ),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex.value == 2
                    ? AppSvg.greenCategory
                    : AppSvg.blackCategory,
              ),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: SvgPicture.asset(
                controller.selectedIndex.value == 3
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
