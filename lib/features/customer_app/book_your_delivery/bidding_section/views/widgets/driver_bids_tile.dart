import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/container/profile_with_rating.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DriverBidsTile extends StatelessWidget {
  final String rating;
  final String? imageUrl;
  final String rate;
  final String name;
  final void Function()? onTap;
  const DriverBidsTile({
    super.key,
    required this.rating,
    this.imageUrl,
    required this.rate,
    required this.name,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: sizer.w(6)),
      leading: ProfileWithRating(rating: rating, imageUrl: imageUrl),
      title: MyMontserratText(
        text: rate.toString(),
        color: AppColor.black,
        fontSize: sizer.w(16),
      ),
      subtitle: MyMontserratText(
        text: name.toString(),
        color: AppColor.textGrey,
        fontSize: sizer.w(14),
        fontWeight: FontWeight.w500,
      ),
      trailing: StatusContainer(
        onTap: onTap,
        title: L10n.tr.seeDetail,
        containerColor: AppColor.greenText.withAlpha((0.1 * 255).round()),
        textColor: AppColor.greenText,
        radius: sizer.w(65),
        fontSize: sizer.w(14),
      ),
    );
  }
}







