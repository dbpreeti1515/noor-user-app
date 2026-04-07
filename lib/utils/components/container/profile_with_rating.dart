import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ProfileWithRating extends StatelessWidget {
  final String? imageUrl;
  final String? rating;
  const ProfileWithRating({super.key, this.imageUrl, this.rating});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      width: sizer.w(77),
      height: sizer.w(77),
      child: Stack(
        children: [
          Container(
            alignment: Alignment.center,
            height: sizer.w(65),
            decoration: BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAlias,
            child:
                imageUrl != null
                    ? Image.network(
                      imageUrl.toString(),
                      fit: BoxFit.cover,
                      height: sizer.w(65),
                      loadingBuilder: (context, child, loadingProgress) {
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
                                  loadingProgress.expectedTotalBytes != null
                                      ? loadingProgress.cumulativeBytesLoaded /
                                          loadingProgress.expectedTotalBytes!
                                      : null,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.person);
                      },
                    )
                    : Icon(Icons.person),
          ),
          Positioned(
            bottom: sizer.w(0.04),
            right: sizer.w(12),
            child: Container(
              height: sizer.h(28),
              width: sizer.w(52),
              decoration: BoxDecoration(
                color: AppColor.bgColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: rating ?? '',
                    fontSize: sizer.w(12),
                    color: AppColor.textGreyColor3,
                    fontWeight: FontWeight.w600,
                  ),
                  Icon(
                    Icons.star,
                    color: AppColor.texthighlight,
                    size: sizer.w(21),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}


