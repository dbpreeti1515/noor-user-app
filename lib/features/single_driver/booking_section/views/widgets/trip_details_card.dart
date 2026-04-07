import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TripDetailsCard extends StatelessWidget {
  final String vehicleInfo;
  final String date;
  final String time;

  const TripDetailsCard({
    super.key,
    required this.vehicleInfo,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(sizer.w(18)),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(sizer.w(20)),
        border: Border.all(
          color: AppColor.black.withAlpha((.05 * 255).round()),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.02 * 255).round()),
            blurRadius: 10,
            spreadRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyMontserratText(
            text: L10n.tr.sd_tripDetails,
            fontSize: sizer.w(16),
            fontWeight: FontWeight.w500,
            color: AppColor.shelterBlack,
          ),
          SizedBox(height: sizer.w(20)),
          _buildDetailRow(sizer, L10n.tr.sd_vehicleInformation, vehicleInfo),
          SizedBox(height: sizer.w(15)),
          _buildDetailRow(sizer, L10n.tr.sd_date, date),
          SizedBox(height: sizer.w(15)),
          _buildDetailRow(sizer, L10n.tr.sd_time, time),
        ],
      ),
    );
  }

  Widget _buildDetailRow(AppSizer sizer, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        MyMontserratText(
          text: label,
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w500,
          color: AppColor.textColor,
        ),
        SizedBox(
          width: sizer.w(200),
          child: MyMontserratText(
            text: value,
            fontSize: sizer.w(14),
            fontWeight: FontWeight.w500,
            color: AppColor.textGrey,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}











