import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class RouteInformationCard extends StatelessWidget {
  final List<RouteItemData> items;

  const RouteInformationCard({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(sizer.w(20)),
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
            text: L10n.tr.sd_routeInformation,
            fontSize: sizer.w(16),
            fontWeight: FontWeight.w600,
            color: AppColor.shelterBlack,
          ),
          SizedBox(height: sizer.w(20)),
          ...items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return Column(
              children: [
                RouteInformationItem(data: item),
                if (index != items.length - 1) SizedBox(height: sizer.w(20)),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class RouteItemData {
  final String title;
  final String address;
  final String iconPath;
  final bool isPickUp;

  // Pick Up Fields
  final String? senderName;
  final String? phoneNumber;
  final String? pickupDate;
  final String? pickupTime;

  // Drop Off Fields
  final String? receiverName;
  final String? receiverNumber;
  final String? orderType;
  final String? approximateWeight;
  final String? dimensions;
  final String? description;
  final bool initiallyExpanded;

  RouteItemData({
    required this.title,
    required this.address,
    required this.iconPath,
    required this.isPickUp,
    this.senderName,
    this.phoneNumber,
    this.pickupDate,
    this.pickupTime,
    this.receiverName,
    this.receiverNumber,
    this.orderType,
    this.approximateWeight,
    this.dimensions,
    this.description,
    this.initiallyExpanded = false,
  });
}

class RouteInformationItem extends StatefulWidget {
  final RouteItemData data;

  const RouteInformationItem({super.key, required this.data});

  @override
  State<RouteInformationItem> createState() => _RouteInformationItemState();
}

class _RouteInformationItemState extends State<RouteInformationItem> {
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
                          ? AppColor.buttonColor.withAlpha(25)
                          : AppColor.greenText2.withAlpha(50),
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
                          text: widget.data.title,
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
                      text: widget.data.address,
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
                          if (widget.data.senderName != null || widget.data.phoneNumber != null) ...[
                             _buildGridRow(
                               sizer,
                               label1: L10n.tr.sd_senderName,
                               value1: widget.data.senderName ?? '',
                               label2: L10n.tr.sd_phoneNumber,
                               value2: widget.data.phoneNumber ?? '',
                             ),
                            SizedBox(height: sizer.w(15)),
                          ],
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.sd_pickupDate,
                              value1: widget.data.pickupDate ?? '',
                              label2: L10n.tr.sd_pickupTime,
                              value2: widget.data.pickupTime ?? '',
                            ),
                          ] else ...[
                          if (widget.data.receiverName != null || widget.data.receiverNumber != null) ...[
                             _buildGridRow(
                               sizer,
                               label1: L10n.tr.sd_receiverName,
                               value1: widget.data.receiverName ?? '',
                               label2: L10n.tr.sd_receiverNumber,
                               value2: widget.data.receiverNumber ?? '',
                             ),
                             SizedBox(height: sizer.w(15)),
                          ],
                            _buildGridRow(
                              sizer,
                              label1: L10n.tr.sd_orderType,
                              value1: widget.data.orderType ?? '',
                              label2: L10n.tr.sd_approximateWeight,
                              value2: widget.data.approximateWeight ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildDataBlock(
                              sizer,
                              L10n.tr.sd_lengthWidthHeight,
                              widget.data.dimensions ?? '',
                            ),
                            SizedBox(height: sizer.w(15)),
                            _buildDataBlock(
                              sizer,
                              L10n.tr.sd_deliveryProductDescription,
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











