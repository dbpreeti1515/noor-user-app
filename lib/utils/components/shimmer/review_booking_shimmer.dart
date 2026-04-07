import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ReviewBookingShimmer extends StatelessWidget {
  const ReviewBookingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    Widget shimmerBox({double? height, double? width, double radius = 14}) {
      return Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.all(sizer.w(16)),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          children: [
            /// BIG CARD SHIMMER (matches screenshot)
            shimmerBox(
              height: sizer.h(630),
              width: double.infinity,
              radius: 18,
            ),

            SizedBox(height: sizer.h(30)),

            /// BUTTON SHIMMER
            shimmerBox(height: 55, width: double.infinity, radius: 12),
          ],
        ),
      ),
    );
  }
}


