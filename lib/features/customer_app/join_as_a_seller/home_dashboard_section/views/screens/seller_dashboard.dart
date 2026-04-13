import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_chat_section/controllers/seller_chat_list_controller.dart';
import 'package:seer_app/utils/chat_widgets/chat_tile.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/home_dashboard_section/views/controllers/seller_profile_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/home_dashboard_section/views/widgets/count_container.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerDashboard extends StatelessWidget {
  final controller = Get.put(SellerProfileController());
  final chatController = Get.put(SellerChatListController());
  SellerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        automaticallyImplyLeading: false,
        title: InkWell(
          onTap: () {
            context.pushNamed(RouteConstants.profile, extra: "seller");
          },
          child: Row(
            children: [
              Obx(() {
                final seller = controller.sellerModel.value;
                return Container(
                  width: sizer.w(52),
                  height: sizer.w(52),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(width: 1, color: AppColor.borderColor),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(sizer.w(52)),
                    child:
                        controller.isLoading.value
                            ? Container(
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
                              ),
                            )
                            : Image.network(
                              seller?.businessLogo ?? '',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Padding(
                                  padding: EdgeInsets.all(sizer.w(8)),
                                  child: SvgPicture.asset(
                                    AppSvg.profileLogo,
                                    fit: BoxFit.scaleDown,
                                    colorFilter: ColorFilter.mode(
                                      AppColor.borderColor,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                );
                              },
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
                            ),
                  ),
                );
              }),
              SizedBox(width: sizer.w(11)),
              MyMontserratText(
                text: L10n.tr.dashboard,
                fontSize: sizer.w(16),
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
        actionsPadding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        actions: [
          InkWell(
            onTap: () {
              context.pushNamed(RouteConstants.notificationList);
            },
            child: SizedBox(
              child: SvgPicture.asset(
                AppSvg.notification,
                fit: BoxFit.contain,
                height: sizer.h(24),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(17)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(() {
                final seller = controller.sellerModel.value;
                return MyMontserratText(
                  text:
                      '${L10n.tr.welcomeBack}, ${seller?.businessShopName ?? ''}!',
                  fontSize: sizer.w(20),
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                );
              }),
              SizedBox(height: sizer.w(21)),
              Obx(() {
                if (controller.isLoading.value) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      AppShimerEffect.buildDefaultShimmer(
                        height: sizer.w(112),
                        width: sizer.w(181),
                        radius: sizer.w(15),
                      ),
                      AppShimerEffect.buildDefaultShimmer(
                        height: sizer.w(112),
                        width: sizer.w(181),
                        radius: sizer.w(15),
                      ),
                    ],
                  );
                }
                return IntrinsicHeight(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CountContainer(
                        title: L10n.tr.totalChats,
                        count: controller.totalChats.value,
                        color: AppColor.texthighlight.withValues(alpha: .1),
                      ),
                      SizedBox(width: sizer.w(11)),
                      CountContainer(
                        onTap: () {
                          final contoller =
                              Get.find<CustomerBottomBarController>();
                          contoller.changeIndex(2);
                        },
                        title: L10n.tr.totalProduct,
                        count: controller.totalProducts.value,
                        color: AppColor.primaryColor3.withValues(alpha: .1),
                      ),
                    ],
                  ),
                );
              }),
              SizedBox(height: sizer.w(21)),
              Card(
                elevation: 0.1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(sizer.w(11)),
                ),
                child: Padding(
                  padding: EdgeInsets.all(sizer.w(17)),
                  child: Obx(() {
                    if (chatController.isLoading.value) {
                      return AppShimerEffect.buildchatListShimmer(
                        context,
                      ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0);
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyMontserratText(
                          text: L10n.tr.customerChat,
                          fontSize: sizer.w(16),
                          color: AppColor.shelterBlack,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: sizer.w(13)),
                        chatController.chatList.isEmpty
                            ? SizedBox(
                              height: sizer.h(450),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Lottie.asset(
                                      AppJson.noData,
                                      height: sizer.h(200),
                                    ),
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
                              itemCount: chatController.chatList.length,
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
                                final chat = chatController.chatList[index];
                                return ChatTile(
                                  onTap: () {
                                    context.pushNamed(
                                      RouteConstants.sellerChatDetails,
                                      extra: {
                                        'id': chat.sId,
                                        'name': chat.chatPartner?.name,
                                        'imageUrl':
                                            chat.chatPartner?.profilePicture,
                                      },
                                    );
                                  },
                                  name: chat.chatPartner?.name ?? '',
                                  message: chat.lastMessage?.text ?? '',
                                  time: TFormatter.timeAgo(
                                    chat.lastMessage?.createdAt ?? '',
                                  ),
                                  imageUrl:
                                      chat.chatPartner?.profilePicture ?? '',
                                );
                              },
                            ),
                      ],
                    );
                  }),
                ),
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}
