import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/utils.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';

class TripContainer extends StatelessWidget {
  final String? tripId;
  final String? imageUrl;
  final String? name;
  final String? number;
  final String? address;
  final String? tagText;
  final BookingTripsStatus? tagColor;
  final bool isLoading;

  const TripContainer({
    super.key,
    this.tripId,
    this.imageUrl,
    this.name,
    this.number,
    this.address,
    this.tagText,
    this.tagColor,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      width: sizer.w(387),
      padding: EdgeInsets.all(sizer.w(15)),
      decoration: BoxDecoration(
        color: AppColor.white,
        border: Border.all(
          width: 0.5,
          color: AppColor.black.withValues(alpha: 0.1),
        ),
        borderRadius: BorderRadius.circular(sizer.w(12)),
      ),
      child:
          isLoading
              ? Shimmer.fromColors(
                baseColor: AppColor.textGreyColor2.withValues(alpha: 0.3),
                highlightColor: AppColor.textGreyColor2.withValues(alpha: 0.1),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: sizer.w(120),
                          height: sizer.h(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(sizer.w(4)),
                          ),
                        ),
                        Container(
                          width: sizer.w(80),
                          height: sizer.h(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(sizer.w(4)),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.h(15)),
                    Row(
                      children: [
                        Container(
                          width: sizer.w(50),
                          height: sizer.w(50),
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
                              Container(
                                width: sizer.w(100),
                                height: sizer.h(16),
                                color: Colors.white,
                              ),
                              SizedBox(height: sizer.h(6)),
                              Container(
                                width: sizer.w(140),
                                height: sizer.h(14),
                                color: Colors.white,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.h(15)),
                    Row(
                      children: [
                        Container(
                          width: sizer.w(18),
                          height: sizer.w(18),
                          color: Colors.white,
                        ),
                        SizedBox(width: sizer.h(8)),
                        Container(
                          width: sizer.w(200),
                          height: sizer.h(16),
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ],
                ),
              )
              : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyMontserratText(
                        text: '${L10n.tr.dr_tripId} : ${tripId ?? ''}',
                        color: AppColor.greenText,
                        fontSize: sizer.w(12),
                      ),
                      if (tagText != null)
                        MyMontserratText(
                          text: tagText!,
                          color: ColorUtils.getTripStatusColor(
                            tagColor ?? BookingTripsStatus.scheduled,
                          ),
                          fontSize: sizer.w(15),
                          fontWeight: FontWeight.w600,
                        ),
                    ],
                  ),
                  CustumerCard(
                    imageUrl: imageUrl ?? AppImages.profileDummy,
                    name: name ?? '',
                    number: number ?? '',
                    isLoading: false,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(AppSvg.location2),
                      SizedBox(width: sizer.w(4.3)),
                      Expanded(
                        child: MyMontserratText(
                          text: address ?? '',
                          color: AppColor.textGreyColor,
                          fontSize: sizer.w(13.76),
                          fontWeight: FontWeight.w500,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
    );
  }
}

class CustumerCard extends StatelessWidget {
  final String? imageUrl;
  final String? name;
  final String? number;
  final bool trailingIcon;
  final bool isLoading;

  const CustumerCard({
    super.key,
    this.imageUrl,
    this.name,
    this.number,
    this.trailingIcon = true,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    if (isLoading) {
      return ListTile(
        contentPadding: EdgeInsets.zero,
        leading: ClipOval(
          child: AppShimerEffect.buildDefaultShimmer(
            width: sizer.w(60.2),
            height: sizer.w(60.2),
            radius: sizer.w(30.1),
          ),
        ),
        title: AppShimerEffect.buildDefaultShimmer(
          width: sizer.w(120),
          height: sizer.h(18),
          radius: sizer.w(6),
        ),
        subtitle: Padding(
          padding: EdgeInsets.only(top: sizer.h(4)),
          child: AppShimerEffect.buildDefaultShimmer(
            width: sizer.w(100),
            height: sizer.h(14),
            radius: sizer.w(6),
          ),
        ),
        trailing: trailingIcon ? SizedBox(width: sizer.w(23.65)) : null,
      );
    }

    final url = imageUrl?.trim();
    final isNetwork =
        url != null &&
        (url.startsWith('http://') || url.startsWith('https://'));

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        decoration: BoxDecoration(shape: BoxShape.circle),
        width: sizer.w(60.2),
        height: sizer.w(60.2),
        child: ClipOval(
          child:
              isNetwork
                  ? Image.network(
                    url,
                    fit: BoxFit.cover,
                    width: sizer.w(60.2),
                    height: sizer.w(60.2),
                    errorBuilder: (context, error, stackTrace) {
                      return Image.asset(
                        AppImages.profileDummy,
                        fit: BoxFit.cover,
                        width: sizer.w(60.2),
                        height: sizer.w(60.2),
                      );
                    },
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
                            color: AppColor.primaryColor2,
                            value:
                                loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                          ),
                        ),
                      );
                    },
                  )
                  : Image.asset(
                    AppImages.profileDummy,
                    width: sizer.w(60.2),
                    height: sizer.w(60.2),
                    fit: BoxFit.cover,
                  ),
        ),
      ),
      title:
          (name != null && name!.isNotEmpty)
              ? MyMontserratText(
                text: name!,
                color: AppColor.black,
                fontSize: sizer.w(15.91),
                fontWeight: FontWeight.w500,
                maxLines: 1,
              )
              : null,
      subtitle:
          (number != null && number!.isNotEmpty)
              ? MyMontserratText(
                text: '${L10n.tr.dr_contactNumber} : $number',
                color: AppColor.textGrey,
                fontSize: sizer.w(11.61),
                fontWeight: FontWeight.w500,
              )
              : null,
      trailing:
          trailingIcon
              ? Padding(
                padding: EdgeInsets.all(sizer.w(12.9)),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: sizer.w(23.65),
                  color: AppColor.textGreyColor2,
                ),
              )
              : GestureDetector(
                onTap: () async {
                  if (number != null && number!.isNotEmpty) {
                    final Uri launchUri = Uri(
                      scheme: 'tel',
                      path: number!.replaceAll(RegExp(r'\s+'), ''),
                    );
                    if (await canLaunchUrl(launchUri)) {
                      await launchUrl(launchUri);
                    } else {
                      debugPrint('Could not launch $launchUri');
                    }
                  }
                },
                child: Padding(
                  padding: EdgeInsets.only(right: sizer.w(12)),
                  child: SvgPicture.asset(AppSvg.callButton),
                ),
              ),
    );
  }
}












