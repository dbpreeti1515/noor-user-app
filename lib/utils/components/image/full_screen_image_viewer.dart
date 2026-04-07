import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ImageView {
  static void showImageView({
    required BuildContext context,
    required String image,
  }) {
    final sizer = AppSizer(context);
    showDialog(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withAlpha(200),
      builder: (_) {
        return Stack(
          children: [
            // Full screen image
            SizedBox.expand(
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Image.network(
                  image,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return SvgPicture.asset(
                      AppSvg.profileLogo,
                      fit: BoxFit.scaleDown,
                      height: sizer.h(40),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) {
                      return child;
                    }

                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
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
                                  loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                            ),
                          ),
                          MyMontserratText(
                            text:
                                "${(loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes! * 100).toStringAsFixed(0)}%",
                            fontSize: sizer.w(14),
                            fontWeight: FontWeight.w500,
                            color: AppColor.containerColor2,
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            // Close button
            Positioned(
              top: MediaQuery.of(context).padding.top + 12,
              right: 16,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.white,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.close,
                    color: AppColor.black,
                    size: 25,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}


