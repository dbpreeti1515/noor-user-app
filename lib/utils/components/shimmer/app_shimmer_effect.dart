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
    final sizer = AppSizer(context);
    final baseColor = AppColor.naturalGrey.withValues(alpha: 0.3);
    final highlightColor = AppColor.naturalGrey.withValues(alpha: 0.1);

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: 3,
      separatorBuilder: (_, __) => SizedBox(height: sizer.h(12)),
      itemBuilder: (_, __) {
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(sizer.w(21.5)),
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
                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: sizer.w(50),
                      height: sizer.h(45),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                    SizedBox(width: sizer.w(12)),
                    Container(
                      width: sizer.w(50),
                      height: sizer.h(45),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                    Spacer(),
                    Container(
                      width: sizer.w(110),
                      height: sizer.h(55),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(8)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: sizer.h(15)),
                Container(
                  width: sizer.w(140),
                  height: sizer.h(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(6)),
                  ),
                ),
                SizedBox(height: sizer.h(8)),
                Container(
                  width: sizer.w(110),
                  height: sizer.h(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(6)),
                  ),
                ),
                SizedBox(height: sizer.h(15)),
                ...List.generate(
                  3,
                  (index) => Padding(
                    padding: EdgeInsets.only(bottom: sizer.h(12)),
                    child: Row(
                      children: [
                        Container(
                          width: sizer.w(35),
                          height: sizer.w(35),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: sizer.w(10)),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: sizer.w(60),
                                height: sizer.h(12),
                                color: Colors.white,
                              ),
                              SizedBox(height: sizer.h(4)),
                              Container(
                                width: double.infinity,
                                height: sizer.h(14),
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: sizer.h(10)),
                Container(
                  width: double.infinity,
                  height: sizer.h(45),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                  ),
                ),
                SizedBox(height: sizer.h(15)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: sizer.w(150),
                      height: sizer.h(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(6)),
                      ),
                    ),
                    Container(
                      width: sizer.w(100),
                      height: sizer.h(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(6)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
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
    final sizer = AppSizer(context);
    return ListView.separated(
      separatorBuilder: (context, index) {
        return SizedBox(height: sizer.h(10));
      },
      itemCount: 5,
      padding: EdgeInsets.symmetric(horizontal: sizer.w(10)),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return GestureDetector(
          child: SizedBox(
            width: sizer.w(387),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                      top: sizer.w(21),
                      left: sizer.w(21),
                      right: sizer.w(21),
                    ),
                    child: Column(
                      children: [
                        /// ORDER HEADER
                        Row(
                          children: [
                            AppShimerEffect.buildDefaultShimmer(
                              width: sizer.w(49),
                              height: sizer.w(49),
                              radius: 10,
                            ),

                            SizedBox(width: sizer.w(17)),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppShimerEffect.buildDefaultShimmer(
                                  width: sizer.w(80),
                                  height: sizer.h(10),
                                ),
                                SizedBox(height: sizer.h(5)),
                                AppShimerEffect.buildDefaultShimmer(
                                  width: sizer.w(120),
                                  height: sizer.h(12),
                                ),
                              ],
                            ),

                            const Spacer(),

                            AppShimerEffect.buildDefaultShimmer(
                              width: sizer.w(90),
                              height: sizer.h(20),
                              radius: 12,
                            ),
                          ],
                        ),

                        SizedBox(height: sizer.h(25)),

                        /// PICKUP SHIMMER
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppShimerEffect.buildDefaultShimmer(
                              width: sizer.w(47),
                              height: sizer.w(47),
                              radius: 10,
                            ),

                            SizedBox(width: sizer.w(9)),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppShimerEffect.buildDefaultShimmer(
                                    width: sizer.w(70),
                                    height: sizer.h(10),
                                  ),

                                  SizedBox(height: sizer.h(4)),

                                  AppShimerEffect.buildDefaultShimmer(
                                    width: double.infinity,
                                    height: sizer.h(12),
                                  ),

                                  SizedBox(height: sizer.h(4)),

                                  AppShimerEffect.buildDefaultShimmer(
                                    width: sizer.w(160),
                                    height: sizer.h(10),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: sizer.h(25)),

                        /// DROP OFF SHIMMER
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppShimerEffect.buildDefaultShimmer(
                              width: sizer.w(47),
                              height: sizer.w(47),
                              radius: 10,
                            ),

                            SizedBox(width: sizer.w(9)),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppShimerEffect.buildDefaultShimmer(
                                    width: sizer.w(80),
                                    height: sizer.h(10),
                                  ),

                                  SizedBox(height: sizer.h(4)),

                                  AppShimerEffect.buildDefaultShimmer(
                                    width: double.infinity,
                                    height: sizer.h(12),
                                  ),

                                  SizedBox(height: sizer.h(4)),

                                  AppShimerEffect.buildDefaultShimmer(
                                    width: sizer.w(160),
                                    height: sizer.h(10),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: sizer.h(15)),

                  /// BOTTOM BUTTON SHIMMER
                  AppShimerEffect.buildDefaultShimmer(
                    width: double.infinity,
                    height: sizer.h(45),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(16),
                      bottomRight: Radius.circular(16),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static Widget buildProductDetailShimmer(BuildContext context) {
    final sizer = AppSizer(context);

    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: SingleChildScrollView(
        // ✅ prevents vertical overflow
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max, // ✅ safer
            children: [
              SizedBox(height: sizer.h(20)),

              // 🔹 Image carousel shimmer
              Container(
                height: sizer.h(426),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(16)),
                ),
              ),

              SizedBox(height: sizer.h(20)),

              // 🔹 Page indicator shimmer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  4,
                  (index) => Container(
                    height: sizer.w(10),
                    width: sizer.w(10),
                    margin: EdgeInsets.symmetric(horizontal: sizer.w(2)),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              SizedBox(height: sizer.h(25)),

              // 🔹 Product title shimmer
              Container(
                height: sizer.h(22),
                width: sizer.w(220),
                color: Colors.white,
              ),

              SizedBox(height: sizer.h(12)),

              // 🔹 Category chip shimmer
              Container(
                height: sizer.h(26),
                width: sizer.w(120),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(sizer.w(30)),
                ),
              ),

              SizedBox(height: sizer.h(20)),

              // 🔹 Description shimmer
              ...List.generate(
                2,
                (_) => Padding(
                  padding: EdgeInsets.only(bottom: sizer.h(8)),
                  child: Container(
                    height: sizer.h(14),
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height: sizer.h(16)),

              // 🔹 Stock status shimmer
              Row(
                children: [
                  Container(
                    height: sizer.w(20),
                    width: sizer.w(20),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: sizer.w(8)),
                  Container(
                    height: sizer.h(14),
                    width: sizer.w(80),
                    color: Colors.white,
                  ),
                ],
              ),

              SizedBox(height: sizer.h(28)),

              // 🔹 Seller title shimmer
              Container(
                height: sizer.h(16),
                width: sizer.w(80),
                color: Colors.white,
              ),

              SizedBox(height: sizer.h(10)),

              // 🔹 Seller card shimmer (FIXED ✅)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: sizer.w(65),
                    width: sizer.w(65),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: sizer.w(8)),

                  Expanded(
                    // ✅ THIS FIXES YOUR ERROR
                    child: Container(
                      height: sizer.h(65),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(sizer.w(14)),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: sizer.h(20)),
            ],
          ),
        ),
      ),
    );
  }

  static Widget buildProductBottomShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.w(15)),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: sizer.h(14),
                    width: sizer.w(80),
                    color: AppColor.white,
                  ),
                  SizedBox(height: sizer.h(6)),
                  Container(
                    height: sizer.h(20),
                    width: sizer.w(120),
                    color: Colors.white,
                  ),
                ],
              ),
              Container(
                height: sizer.w(50),
                width: sizer.w(241),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(sizer.w(25)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static Widget buildchatListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 10,
      separatorBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
          child: Divider(color: AppColor.border2, thickness: 1),
        );
      },
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
          child: Column(
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: AppShimerEffect.buildDefaultShimmer(
                  width: sizer.w(50),
                  height: sizer.h(50),
                  borderRadius: BorderRadius.circular(sizer.w(100)),
                ),
                title: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(100),
                      height: sizer.h(20),
                      borderRadius: BorderRadius.circular(sizer.w(8)),
                    ),
                    SizedBox(height: sizer.h(4)),
                    AppShimerEffect.buildDefaultShimmer(
                      width: sizer.w(150),
                      height: sizer.h(20),
                      borderRadius: BorderRadius.circular(sizer.w(8)),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: AppShimerEffect.buildDefaultShimmer(
                  width: sizer.w(150),
                  height: sizer.h(20),
                  borderRadius: BorderRadius.circular(sizer.w(8)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static Widget buildVehicleShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.w(15)),
        child: Column(
          children: [
            Container(
              height: sizer.w(121),
              width: sizer.w(215),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(sizer.w(16)),
              ),
            ),
            SizedBox(height: sizer.h(10)),
            Container(
              height: sizer.h(20),
              width: sizer.w(215),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(sizer.w(5)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
