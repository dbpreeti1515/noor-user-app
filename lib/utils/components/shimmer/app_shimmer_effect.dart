import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:shimmer/shimmer.dart';

class AppShimerEffect {
  static Widget buildCategoryListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      height: sizer.h(144),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
        itemBuilder: (_, index) {
          return Shimmer.fromColors(
            baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
            highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
            child: SizedBox(
              width: sizer.w(70),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: sizer.w(70),
                    width: sizer.w(70),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.white,
                    ),
                  ),
                  SizedBox(height: sizer.h(5)),
                  Container(
                    height: sizer.w(15),
                    width: sizer.w(70),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(sizer.w(5)),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget buildProductListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: Container(
        width: sizer.w(138),
        padding: EdgeInsets.all(sizer.w(12)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sizer.w(16)),
          border: Border.all(width: 1, color: AppColor.border2),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              // width: sizer.w(142),
              height: sizer.h(100),
              decoration: BoxDecoration(
                color: AppColor.white,
                borderRadius: BorderRadius.circular(sizer.w(13)),
              ),
            ),

            SizedBox(height: sizer.h(8)),

            Container(
              height: sizer.h(14),
              width: sizer.w(100),
              color: AppColor.white,
            ),

            SizedBox(height: sizer.h(6)),

            Container(
              height: sizer.h(12),
              width: sizer.w(60),
              color: AppColor.white,
            ),

            SizedBox(height: sizer.h(8)),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: sizer.h(12),
                  width: sizer.w(40),
                  color: AppColor.white,
                ),

                Container(
                  height: sizer.w(25),
                  width: sizer.w(54),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(sizer.w(9)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  static Widget buildDefaultShimmer({
    required double width,
    required double height,
    double radius = 3.0,
    Color? color,
  }) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[400]!,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: color ?? AppColor.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  static Widget buildProductDetailShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                  decoration: BoxDecoration(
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

            // 🔹 Description shimmer (3 lines)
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

            // 🔹 Seller card shimmer
            Row(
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
                Container(
                  height: sizer.h(65),
                  width: sizer.w(300),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(sizer.w(14)),
                  ),
                ),
              ],
            ),
          ],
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

  static Widget buildOrderListShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return ListView.builder(
      itemCount: 5,
      padding: EdgeInsets.symmetric(horizontal: sizer.w(10)),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: sizer.w(9)),
          child: Shimmer.fromColors(
            baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
            highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
            child: Container(
              width: sizer.w(390),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(sizer.w(21)),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: sizer.w(49),
                              width: sizer.w(49),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: sizer.w(17)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: sizer.h(12),
                                  width: sizer.w(40),
                                  color: Colors.white,
                                ),
                                SizedBox(height: sizer.h(5)),
                                Container(
                                  height: sizer.h(12),
                                  width: sizer.w(100),
                                  color: Colors.white,
                                ),
                              ],
                            ),
                            const Spacer(),
                            Container(
                              height: sizer.h(25),
                              width: sizer.w(80),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(sizer.w(5)),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: sizer.h(19)),
                        // Pickup
                        Row(
                          children: [
                            Container(
                              height: sizer.w(47),
                              width: sizer.w(47),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: sizer.w(9)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: sizer.h(14),
                                  width: sizer.w(60),
                                  color: Colors.white,
                                ),
                                SizedBox(height: sizer.h(4)),
                                Container(
                                  height: sizer.h(14),
                                  width: sizer.w(150),
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: sizer.h(9)),
                        // Drop
                        Row(
                          children: [
                            Container(
                              height: sizer.w(47),
                              width: sizer.w(47),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: sizer.w(9)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: sizer.h(14),
                                  width: sizer.w(60),
                                  color: Colors.white,
                                ),
                                SizedBox(height: sizer.h(4)),
                                Container(
                                  height: sizer.h(14),
                                  width: sizer.w(150),
                                  color: Colors.white,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: sizer.h(90),
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(16),
                      ),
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

  static Widget buildNotificationShimmer(BuildContext context) {
    final sizer = AppSizer(context);
    return Shimmer.fromColors(
      baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
      highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
      child: ListView.separated(
        padding: EdgeInsets.all(sizer.w(16)),
        itemCount: 8,
        separatorBuilder: (_, __) => SizedBox(height: sizer.h(12)),
        itemBuilder: (_, __) {
          return Container(
            padding: EdgeInsets.all(sizer.w(12)),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(sizer.w(12)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: sizer.w(44),
                  height: sizer.w(44),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
                SizedBox(width: sizer.w(12)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: sizer.h(14),
                            width: sizer.w(150),
                            color: Colors.white,
                          ),
                          Container(
                            height: sizer.h(10),
                            width: sizer.w(40),
                            color: Colors.white,
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(8)),
                      Container(
                        height: sizer.h(12),
                        width: double.infinity,
                        color: Colors.white,
                      ),
                      SizedBox(height: sizer.h(4)),
                      Container(
                        height: sizer.h(12),
                        width: sizer.w(200),
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
