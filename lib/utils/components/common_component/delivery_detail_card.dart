import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class DeliveryDetailCard extends StatelessWidget {
  final List<DeliveryDetailItemData> items;
  final String? title;
  const DeliveryDetailCard({super.key, required this.items, this.title});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: title ?? L10n.tr.deliveryDetails,
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: AppColor.shelterBlack,
        ),
        SizedBox(height: sizer.w(20)),
        ...items.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value;
          return Column(
            children: [
              DeliveryDetailItem(data: item),
              if (index != items.length - 1) SizedBox(height: sizer.w(20)),
            ],
          );
        }),
      ],
    );
  }
}

class DeliveryDetailItem extends StatefulWidget {
  final DeliveryDetailItemData data;

  const DeliveryDetailItem({super.key, required this.data});

  @override
  State<DeliveryDetailItem> createState() => _DeliveryDetailItemState();
}

class _DeliveryDetailItemState extends State<DeliveryDetailItem> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.data.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          behavior: HitTestBehavior.opaque,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: sizer.w(47),
                height: sizer.w(47),
                decoration: BoxDecoration(
                  color:
                      widget.data.isPickUp
                          ? AppColor.buttonColor.withValues(alpha: .1)
                          : AppColor.greenText2.withValues(alpha: .10),
                  shape: BoxShape.circle,
                ),
                child: SvgPicture.asset(widget.data.iconPath),
              ),
              SizedBox(width: sizer.w(13)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyMontserratText(
                          text: widget.data.title ?? "",
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w600,
                          color: AppColor.textColor,
                        ),
                        Icon(
                          _isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          size: sizer.w(22),
                          color: AppColor.shelterBlack,
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.w(4)),
                    MyMontserratText(
                      text: widget.data.address ?? "",
                      color: AppColor.textGrey,
                      fontWeight: FontWeight.w500,
                      maxLines: 2,
                      fontSize: sizer.w(12),
                    ),
                    AnimatedCrossFade(
                      firstChild: const SizedBox.shrink(),
                      secondChild: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: sizer.w(20)),
                          if (widget.data.isPickUp) ...[
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.senderName,
                              value1: widget.data.senderName ?? '',
                              label2: L10n.tr.phoneNumber,
                              value2: widget.data.phoneNumber ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.pickUpDate,
                              value1: widget.data.pickupDate ?? '',
                              label2: L10n.tr.pickUpTime,
                              value2: widget.data.pickupTime ?? '',
                            ),
                          ] else ...[
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.receiverName,
                              value1: widget.data.receiverName ?? '',
                              label2: L10n.tr.receiverNumber,
                              value2: widget.data.receiverNumber ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.orderType,
                              value1: widget.data.orderType ?? '',
                              label2: L10n.tr.approximateWeight,
                              value2: widget.data.approximateWeight ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildDataBlock(
                              sizer,
                              L10n.tr.lengthXWidthXHeight,
                              widget.data.dimensions ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildDataBlock(
                              sizer,
                              L10n.tr.deliveryProductDescription,
                              widget.data.description ?? '',
                            ),
                          ],
                        ],
                      ),
                      crossFadeState:
                          _isExpanded
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                      duration: const Duration(milliseconds: 300),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildGridRow(
    AppSizer sizer, {
    required String label1,
    required String value1,
    required String label2,
    required String value2,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: _buildDataBlock(sizer, label1, value1)),
        SizedBox(width: sizer.w(20)),
        Expanded(child: _buildDataBlock(sizer, label2, value2)),
      ],
    );
  }

  Widget _buildDataBlock(AppSizer sizer, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MyMontserratText(
          text: label,
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w500,
          color: AppColor.textColor,
        ),
        SizedBox(height: sizer.w(4)),
        MyMontserratText(
          text: value,
          fontSize: sizer.w(12),
          fontWeight: FontWeight.w500,
          color: AppColor.textGrey,
          maxLines: 10,
        ),
      ],
    );
  }
}



