import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:shimmer/shimmer.dart';

class AppShimerEffect {
  static Widget buildDefaultShimmer({
    required double width,
    required double height,
    double radius = 3.0,
    Color? color,
    BorderRadiusGeometry? borderRadius,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColor.white,
          borderRadius: borderRadius ?? BorderRadius.circular(radius),
        ),
      ),
    );
  }

  static Widget buildCategoryListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      height: sizer.h(144),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
        itemBuilder: (_, index) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              buildDefaultShimmer(width: sizer.w(70), height: sizer.w(70), radius: 35),
              SizedBox(height: sizer.h(5)),
              buildDefaultShimmer(width: sizer.w(70), height: sizer.h(15)),
            ],
          );
        },
      ),
    );
  }

  static Widget buildBannerShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return buildDefaultShimmer(width: double.infinity, height: sizer.h(205), radius: 11);
  }

  static Widget buildProductListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      width: sizer.w(138),
      padding: EdgeInsets.all(sizer.w(12)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(sizer.w(16)),
        border: Border.all(width: 1, color: AppColor.border2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildDefaultShimmer(width: double.infinity, height: sizer.h(100), radius: 13),
          SizedBox(height: sizer.h(8)),
          buildDefaultShimmer(width: sizer.w(100), height: sizer.h(14)),
          SizedBox(height: sizer.h(6)),
          buildDefaultShimmer(width: sizer.w(60), height: sizer.h(12)),
        ],
      ),
    );
  }

  static Widget buildNotificationShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return ListView.separated(
      padding: EdgeInsets.all(sizer.w(16)),
      itemCount: 8,
      separatorBuilder: (_, __) => SizedBox(height: sizer.h(12)),
      itemBuilder: (_, __) => buildDefaultShimmer(width: double.infinity, height: sizer.h(60), radius: 12),
    );
  }

  static Widget buildBookingDetailShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 200, radius: 12);
  }

  static Widget buildJobCardShimmerList(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 150, radius: 16);
  }

  static Widget buildChatBubbleShimmer(BuildContext context, {required bool isSender}) {
    return buildDefaultShimmer(width: 200, height: 50, radius: 12);
  }

  static Widget buildOrderListShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 100, radius: 12);
  }

  static Widget buildProductDetailShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 300, radius: 16);
  }

  static Widget buildProductBottomShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 80, radius: 0);
  }

  static Widget buildchatListShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 70, radius: 12);
  }

  static Widget buildVehicleShimmer(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 180, radius: 12);
  }
}
