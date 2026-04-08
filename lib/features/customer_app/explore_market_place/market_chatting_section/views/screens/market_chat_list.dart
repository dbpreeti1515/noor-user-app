import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_chatting_section/controller/market_chat_list_controller.dart';
import 'package:seer_app/utils/chat_widgets/chat_tile.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketChatListScreen extends StatefulWidget {
  const MarketChatListScreen({super.key});

  @override
  State<MarketChatListScreen> createState() => _MarketChatListScreenState();
}

class _MarketChatListScreenState extends State<MarketChatListScreen> {
  final MarketChatListController controller = Get.put(
    MarketChatListController(),
  );
  final RefreshController _refreshController = RefreshController();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.chat),
      body: Padding(
        padding: EdgeInsets.all(sizer.w(4)),
        child: Obx(() {
          if (controller.isLoading.value) {
            return AppShimerEffect.buildchatListShimmer(
              context,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0);
          }
          return SmartRefresher(
            controller: _refreshController,
            enablePullDown: true,
            enablePullUp: false,
            header: CustomHeader(
              height: sizer.w(50),
              builder: (context, mode) {
                return Center(
                  child: Lottie.asset(
                    AppJson.refreshTruck,
                    height: sizer.w(70),
                    width: sizer.w(70),
                  ),
                );
              },
            ),
            onRefresh: () async {
              await controller.getMarketPlaceChatList();
              _refreshController.refreshCompleted();
            },
            child:
                controller.chatList.isEmpty
                    ? SizedBox(
                      height: sizer.h(700),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Lottie.asset(AppJson.noData, height: sizer.h(200)),
                            MyMontserratText(
                              text: L10n.tr.noChatAvailable,
                              color: AppColor.shelterBlack,
                              fontSize: sizer.w(18),
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                        ),
                      ),
                    )
                    : ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: controller.chatList.length,
                      separatorBuilder:
                          (context, index) => Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: sizer.w(16),
                            ),
                            child: Divider(
                              color: AppColor.border2,
                              thickness: 1,
                            ),
                          ),
                      itemBuilder: (context, index) {
                        final chat = controller.chatList[index];
                        return ChatTile(
                          onTap: () {
                            context.pushNamed(
                              RouteConstants.marketChatDetail,
                              extra: {
                                'id': chat.sId,
                                'name': chat.chatPartner?.name,
                                'imageUrl': chat.chatPartner?.profilePicture,
                              },
                            );
                          },
                          name: chat.chatPartner?.name ?? '',
                          message: chat.lastMessage?.text ?? '',
                          time: TFormatter.timeAgo(
                            chat.lastMessage?.createdAt ?? '',
                          ),
                          imageUrl: chat.chatPartner?.profilePicture ?? '',
                        );
                      },
                    ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          );
        }),
      ),
    );
  }
}
