import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ExpandableDeliveryCard extends StatefulWidget {
  final String title;
  final String address;
  final String svgIconPath;
  final bool isSelected;
  final bool isExpandable;
  final bool initiallyExpanded;

  // Drop Off Fields
  final String? receiverName;
  final String? receiverNumber;
  final String? orderType;
  final String? approximateWeight;
  final String? dimensions;
  final String? description;
  final String? status;
  final Color? statusColor;
  // Pick Up Fields
  final String? senderName;
  final String? senderNumber;
  final String? pickupDate;
  final String? pickupTime;

  const ExpandableDeliveryCard({
    super.key,
    required this.title,
    required this.address,
    required this.svgIconPath,
    this.isSelected = false,
    this.isExpandable = true,
    this.initiallyExpanded = false,
    this.receiverName,
    this.receiverNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.description,
    this.senderName,
    this.senderNumber,
    this.pickupDate,
    this.pickupTime,
    this.status,
    this.statusColor,
  });

  @override
  State<ExpandableDeliveryCard> createState() => _ExpandableDeliveryCardState();
}

class _ExpandableDeliveryCardState extends State<ExpandableDeliveryCard>
    with SingleTickerProviderStateMixin {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      width: sizer.w(387),
      padding: EdgeInsets.all(sizer.w(17)),
      decoration: BoxDecoration(
        color: widget.isSelected ? AppColor.lightGreenBg : Colors.white,
        borderRadius: BorderRadius.circular(sizer.w(15)),
        border: Border.all(
          width: 1,
          color:
              widget.isSelected
                  ? AppColor.greenText
                  : AppColor.black.withAlpha((.15 * 255).round()),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          GestureDetector(
            onTap: () {
              if (widget.isExpandable) {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              }
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(widget.svgIconPath, width: sizer.w(47)),
                SizedBox(width: sizer.w(13)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyMontserratText(
                            text: widget.title,
                            fontSize: sizer.w(16), // Slightly larger
                            fontWeight: FontWeight.w700,
                            color: AppColor.shelterBlack,
                          ),
                          Row(
                            children: [
                              widget.status != null
                                  ? MyMontserratText(
                                    text: widget.status ?? '',
                                    fontSize: sizer.w(16),
                                    fontWeight: FontWeight.w500,
                                    color:
                                        widget.statusColor ??
                                        AppColor.containerColor,
                                  )
                                  : SizedBox.shrink(),
                              SizedBox(width: sizer.w(10)),
                              if (widget.isExpandable)
                                Icon(
                                  _isExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  size: sizer.w(25),
                                  color: AppColor.shelterBlack,
                                ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.w(4)),
                      MyMontserratText(
                        text: widget.address,
                        color: AppColor.grey,
                        fontWeight: FontWeight.w500,
                        maxLines: 2,
                        fontSize: sizer.w(13), // Slightly larger
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Expanded Content
          AnimatedCrossFade(
            firstChild: Container(),
            secondChild: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(19)),
                if (widget.title.toLowerCase().contains("pick") ||
                    widget.senderName != null) ...[
                  // Pick Up Layout
                  if (widget.senderName != null ||
                      widget.senderNumber != null) ...[
                    _buildGridRow(
                      sizer,
                      label1: L10n.tr.dr_senderName,
                      value1: widget.senderName ?? '',
                      label2: L10n.tr.dr_phoneNumber,
                      value2: widget.senderNumber ?? '',
                    ),
                    SizedBox(height: sizer.h(19)),
                  ],
                  _buildGridRow(
                    sizer,
                    label1: L10n.tr.dr_pickupDate,
                    value1: widget.pickupDate ?? '',
                    label2: L10n.tr.dr_pickupTime,
                    value2: widget.pickupTime ?? '',
                  ),
                ] else ...[
                  // Drop Off Layout
                  if (widget.receiverName != null ||
                      widget.receiverNumber != null) ...[
                    _buildGridRow(
                      sizer,
                      label1: L10n.tr.dr_receiverName,
                      value1: widget.receiverName ?? '',
                      label2: L10n.tr.dr_receiverNumber,
                      value2: widget.receiverNumber ?? '',
                    ),
                    SizedBox(height: sizer.h(19)),
                  ],
                  _buildGridRow(
                    sizer,
                    label1: L10n.tr.dr_orderType,
                    value1: widget.orderType ?? '',
                    label2: L10n.tr.dr_approximateWeight,
                    value2: widget.approximateWeight ?? '',
                  ),
                  SizedBox(height: sizer.h(19)),
                  _buildDataBlock(
                    sizer,
                    L10n.tr.dr_lengthWidthHeight,
                    widget.dimensions ?? '',
                  ),
                  SizedBox(height: sizer.h(19)),
                  _buildDataBlock(
                    sizer,
                    L10n.tr.dr_deliveryProductDescription,
                    widget.description ?? '',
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
        SizedBox(width: sizer.w(9)),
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
          fontWeight: FontWeight.w600,
          color: AppColor.shelterBlack,
        ),
        SizedBox(height: sizer.w(4)),
        MyMontserratText(
          text: value,
          fontSize: sizer.w(13), // Consistent font size
          fontWeight: FontWeight.w500,
          color: AppColor.grey,
          maxLines: 10,
        ),
      ],
    );
  }
}












