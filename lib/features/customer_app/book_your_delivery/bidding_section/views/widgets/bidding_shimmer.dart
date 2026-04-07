import 'package:flutter/material.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:shimmer/shimmer.dart';

class BiddingShimmer extends StatelessWidget {
  const BiddingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    Widget shimmerBox({
      required double width,
      required double height,
      double radius = 10,
    }) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(sizer.w(radius)),
        ),
      );
    }

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: Padding(
        padding: EdgeInsets.all(sizer.w(17)),
        child: Shimmer.fromColors(
          baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
          highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Timer Shimmer
              shimmerBox(
                width: double.infinity,
                height: sizer.h(100),
                radius: 12,
              ),

              SizedBox(height: sizer.h(14)),

              // 🔹 Vehicle & Delivery Details Card Shimmer
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(sizer.w(20)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(10)),
                  border: Border.all(
                    color: AppColor.black.withAlpha((.05 * 255).round()),
                    width: 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Vehicle Info
                    Row(
                      children: [
                        shimmerBox(width: sizer.w(100), height: sizer.w(100)),
                        SizedBox(width: sizer.w(14)),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            shimmerBox(
                              width: sizer.w(120),
                              height: sizer.h(16),
                            ),
                            SizedBox(height: sizer.h(8)),
                            shimmerBox(width: sizer.w(80), height: sizer.h(12)),
                            SizedBox(height: sizer.h(4)),
                            shimmerBox(
                              width: sizer.w(150),
                              height: sizer.h(12),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: sizer.h(14)),
                    const Divider(),
                    SizedBox(height: sizer.h(8)),

                    shimmerBox(width: sizer.w(100), height: sizer.h(14)),
                    SizedBox(height: sizer.h(4)),
                    shimmerBox(width: sizer.w(200), height: sizer.h(12)),

                    SizedBox(height: sizer.h(24)),

                    // Delivery Steps
                    ...List.generate(
                      3,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: sizer.h(12)),
                        child: Row(
                          children: [
                            shimmerBox(
                              width: sizer.w(40),
                              height: sizer.w(40),
                              radius: 20,
                            ),
                            SizedBox(width: sizer.w(12)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  shimmerBox(
                                    width: sizer.w(80),
                                    height: sizer.h(12),
                                  ),
                                  SizedBox(height: sizer.h(4)),
                                  shimmerBox(
                                    width: double.infinity,
                                    height: sizer.h(10),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: sizer.h(14)),

              // 🔹 Driver Bids List Shimmer
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(sizer.w(12)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(12)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha((0.02 * 255).round()),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    shimmerBox(width: sizer.w(100), height: sizer.h(16)),
                    SizedBox(height: sizer.h(16)),
                    ...List.generate(
                      3,
                      (index) => Padding(
                        padding: EdgeInsets.only(bottom: sizer.h(12)),
                        child: Row(
                          children: [
                            shimmerBox(
                              width: sizer.w(60),
                              height: sizer.w(60),
                              radius: 30,
                            ),
                            SizedBox(width: sizer.w(12)),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  shimmerBox(
                                    width: sizer.w(120),
                                    height: sizer.h(14),
                                  ),
                                  SizedBox(height: sizer.h(6)),
                                  shimmerBox(
                                    width: sizer.w(80),
                                    height: sizer.h(12),
                                  ),
                                ],
                              ),
                            ),
                            shimmerBox(
                              width: sizer.w(80),
                              height: sizer.h(30),
                              radius: 8,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}






