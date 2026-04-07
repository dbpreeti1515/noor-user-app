import 'package:flutter/widgets.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DeliveryDataFormatter extends StatelessWidget {
  final DeliveryDetailItemData data;

  const DeliveryDataFormatter({super.key, required this.data});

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
              child: _buildDataBlock(
                sizer,
                data.isPickUp ? L10n.tr.senderName : L10n.tr.receiverName,
                (data.isPickUp ? data.senderName : data.receiverName) ?? '',
              ),
            ),
            SizedBox(width: sizer.w(15)),
            Expanded(
              child: _buildDataBlock(
                sizer,
                L10n.tr.phoneNumber,
                (data.isPickUp ? data.phoneNumber : data.receiverNumber) ?? '',
              ),
            ),
          ],
        ),
        if (data.pickupDate != null || data.pickupTime != null) ...[
          data.isPickUp ? SizedBox(height: sizer.h(15)) : SizedBox.shrink(),
          data.isPickUp
              ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _buildDataBlock(
                      sizer,
                      L10n.tr.pickUpDate,
                      data.pickupDate ?? '',
                    ),
                  ),
                  SizedBox(width: sizer.w(15)),
                  Expanded(
                    child: _buildDataBlock(
                      sizer,
                      L10n.tr.pickUpTime,
                      data.pickupTime ?? '',
                    ),
                  ),
                ],
              )
              : SizedBox.shrink(),
        ],
        if (!data.isPickUp &&
            (data.orderType != null || data.approximateWeight != null)) ...[
          SizedBox(height: sizer.h(15)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _buildDataBlock(
                  sizer,
                  L10n.tr.orderType,
                  data.orderType ?? '',
                ),
              ),
              SizedBox(width: sizer.w(15)),
              Expanded(
                child: _buildDataBlock(
                  sizer,
                  L10n.tr.approximateWeight,
                  data.approximateWeight ?? '',
                ),
              ),
            ],
          ),
        ],
        if (!data.isPickUp && data.dimensions != null) ...[
          SizedBox(height: sizer.h(15)),
          _buildDataBlock(
            sizer,
            '${L10n.tr.length} X ${L10n.tr.width} X ${L10n.tr.height}',
            data.dimensions ?? '',
          ),
        ],
        if (!data.isPickUp && data.description != null) ...[
          SizedBox(height: sizer.h(15)),
          _buildDataBlock(
            sizer,
            L10n.tr.deliveryProductDescription,
            data.description ?? '',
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







