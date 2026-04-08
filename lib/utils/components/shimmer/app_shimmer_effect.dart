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
              buildDefaultShimmer(
                width: sizer.w(70),
                height: sizer.w(70),
                radius: 35,
              ),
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
    return buildDefaultShimmer(
      width: double.infinity,
      height: sizer.h(205),
      radius: 11,
    );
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
          buildDefaultShimmer(
            width: double.infinity,
            height: sizer.h(100),
            radius: 13,
          ),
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
      itemBuilder:
          (_, __) => buildDefaultShimmer(
            width: double.infinity,
            height: sizer.h(60),
            radius: 12,
          ),
    );
  }

  static Widget buildBookingDetailShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    final baseColor = AppColor.naturalGrey.withValues(alpha: 0.3);
    final highlightColor = AppColor.naturalGrey.withValues(alpha: 0.1);

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(20)),
        child: Column(
          children: [
            SizedBox(height: sizer.h(20)),
            ...List.generate(
              3,
              (index) => Container(
                margin: EdgeInsets.only(bottom: sizer.h(20)),
                width: double.infinity,
                padding: EdgeInsets.all(sizer.w(20)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(12)),
                  border: Border.all(color: AppColor.border2, width: 0.5),
                ),
                child: Shimmer.fromColors(
                  baseColor: baseColor,
                  highlightColor: highlightColor,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: sizer.w(40),
                            height: sizer.w(40),
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: sizer.w(15)),
                          Container(
                            width: sizer.w(100),
                            height: sizer.h(20),
                            color: Colors.white,
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(15)),
                      Container(
                        width: double.infinity,
                        height: sizer.h(16),
                        color: Colors.white,
                      ),
                      SizedBox(height: sizer.h(8)),
                      Container(
                        width: sizer.w(200),
                        height: sizer.h(16),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildJobCardShimmerList(BuildContext context) {
    return buildDefaultShimmer(width: double.infinity, height: 150, radius: 16);
  }

  static Widget buildChatBubbleShimmer(
    BuildContext context, {
    required bool isSender,
  }) {
    final sizer = AppSizer(context);

    if (isSender) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.h(9)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Padding(
              padding: EdgeInsets.only(right: sizer.w(17)),
              child: AppShimerEffect.buildDefaultShimmer(
                width: sizer.w(50),
                height: sizer.h(12),
              ),
            ),

            SizedBox(height: sizer.h(6)),

            Align(
              alignment: Alignment.centerRight,
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                padding: EdgeInsets.all(sizer.w(10)),
                constraints: BoxConstraints(maxWidth: sizer.w(335)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(14),
                    bottomLeft: Radius.circular(14),
                    bottomRight: Radius.circular(14),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// product image shimmer
                    AppShimerEffect.buildDefaultShimmer(
                      width: double.infinity,
                      height: sizer.h(200),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    SizedBox(height: sizer.h(10)),

                    /// message shimmer
                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(220),
                      height: sizer.h(14),
                    ),

                    SizedBox(height: sizer.h(6)),

                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(150),
                      height: sizer.h(14),
                    ),

                    SizedBox(height: sizer.h(8)),

                    Align(
                      alignment: Alignment.centerRight,
                      child: AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(40),
                        height: sizer.h(10),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    /// Receiver shimmer
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: sizer.h(9),
        horizontal: sizer.w(17),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// avatar shimmer
          AppShimerEffect.buildDefaultShimmer(
            width: sizer.w(43),
            height: sizer.w(43),
            borderRadius: BorderRadius.circular(100),
          ),

          SizedBox(width: sizer.w(9)),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppShimerEffect.buildDefaultShimmer(
                  width: sizer.w(90),
                  height: sizer.h(12),
                ),

                SizedBox(height: sizer.h(6)),

                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(17),
                    vertical: sizer.h(12),
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(sizer.w(13)),
                      bottomRight: Radius.circular(sizer.w(13)),
                      topRight: Radius.circular(sizer.w(13)),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(200),
                        height: sizer.h(14),
                      ),

                      SizedBox(height: sizer.h(6)),

                      AppShimerEffect.buildDefaultShimmer(
                        width: sizer.w(150),
                        height: sizer.h(14),
                      ),

                      SizedBox(height: sizer.h(10)),

                      Align(
                        alignment: Alignment.centerRight,
                        child: AppShimerEffect.buildDefaultShimmer(
                          width: sizer.w(40),
                          height: sizer.h(10),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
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
