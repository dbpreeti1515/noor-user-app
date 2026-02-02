import 'package:flutter/widgets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DeliveryDataFormatter extends StatelessWidget {
  final String? name;
  final String? dateTitle;
  final String? date;
  final String? phoneTitle;
  final String? phoneNumber;
  final String? timeTitle;
  final String? nameTitle;
  final String? time;

  // New fields for Drop-Off
  final String? orderTypeTitle;
  final String? orderType;
  final String? weightTitle;
  final String? weight;
  final String? dimensionsTitle;
  final String? dimensions;
  final String? descriptionTitle;
  final String? description;

  const DeliveryDataFormatter({
    super.key,
    this.nameTitle,
    this.name,
    this.dateTitle,
    this.date,
    this.phoneTitle,
    this.phoneNumber,
    this.timeTitle,
    this.time,
    this.orderTypeTitle,
    this.orderType,
    this.weightTitle,
    this.weight,
    this.dimensionsTitle,
    this.dimensions,
    this.descriptionTitle,
    this.description,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _buildDataBlock(sizer, nameTitle ?? '', name ?? ''),
            ),
            SizedBox(width: sizer.w(15)),
            Expanded(
              child: _buildDataBlock(
                sizer,
                phoneTitle ?? '',
                phoneNumber ?? '',
              ),
            ),
          ],
        ),
        if (date != null || time != null) ...[
          SizedBox(height: sizer.h(15)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDataBlock(sizer, dateTitle ?? '', date ?? ''),
              ),
              SizedBox(width: sizer.w(15)),
              Expanded(
                child: _buildDataBlock(sizer, timeTitle ?? '', time ?? ''),
              ),
            ],
          ),
        ],
        if (orderType != null || weight != null) ...[
          SizedBox(height: sizer.h(15)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDataBlock(
                  sizer,
                  orderTypeTitle ?? '',
                  orderType ?? '',
                ),
              ),
              SizedBox(width: sizer.w(15)),
              Expanded(
                child: _buildDataBlock(sizer, weightTitle ?? '', weight ?? ''),
              ),
            ],
          ),
        ],
        if (dimensions != null) ...[
          SizedBox(height: sizer.h(15)),
          _buildDataBlock(
            sizer,
            dimensionsTitle ?? 'Length X Width X Height',
            dimensions ?? '',
          ),
        ],
        if (description != null) ...[
          SizedBox(height: sizer.h(15)),
          _buildDataBlock(
            sizer,
            descriptionTitle ?? 'Delivery Product Description',
            description ?? '',
          ),
        ],
      ],
    );
  }

  Widget _buildDataBlock(AppSizer sizer, String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title,
          color: AppColor.textColor,
          fontWeight: FontWeight.w500,
          fontSize: sizer.w(14),
        ),
        SizedBox(height: sizer.w(4)),
        MyMontserratText(
          text: value,
          color: AppColor.textGrey,
          fontWeight: FontWeight.normal,
          fontSize: sizer.w(12),
        ),
      ],
    );
  }
}
