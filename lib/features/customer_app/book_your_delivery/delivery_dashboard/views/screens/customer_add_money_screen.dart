import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

import 'package:seer_app/utils/components/buttons/text_button.dart';

class CustomerAddMoneyScreen extends StatefulWidget {
  final String? origin;
  const CustomerAddMoneyScreen({super.key, this.origin});

  @override
  State<CustomerAddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<CustomerAddMoneyScreen> {
  late TextEditingController amountController;
  final walletController = Get.find<WalletController>();

  @override
  void initState() {
    super.initState();
    amountController = TextEditingController(
      text: walletController.inputAmount.value,
    );

    // Listen to inputAmount changes from outside (if any)
    ever(walletController.inputAmount, (String value) {
      if (amountController.text != value) {
        amountController.text = value;
        amountController.selection = TextSelection.fromPosition(
          TextPosition(offset: value.length),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title:
            widget.origin == 'withdraw' ? L10n.tr.withdraw : L10n.tr.addMoney,
        leadingIcon: Icon(
          Icons.arrow_back,
          color: AppColor.black,
          size: sizer.w(24),
        ),
      ),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
                child: Column(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            reverse: true,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IntrinsicWidth(
                                  child: TextField(
                                    controller: amountController,
                                    keyboardType:
                                        const TextInputType.numberWithOptions(
                                          decimal: true,
                                        ),
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.montserrat(
                                      fontSize: sizer.w(48),
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.black,
                                    ),
                                    decoration: const InputDecoration(
                                      border: InputBorder.none,
                                      isDense: true,
                                      contentPadding: EdgeInsets.zero,
                                      hintText: '0',
                                    ),
                                    onChanged: (value) {
                                      walletController.inputAmount.value =
                                          value;

                                      // keep cursor at end
                                      amountController.selection =
                                          TextSelection.fromPosition(
                                            TextPosition(offset: value.length),
                                          );
                                    },
                                  ),
                                ),
                                // SizedBox(width: sizer.w(6)),
                                Text(
                                  'ï·¼',
                                  style: GoogleFonts.montserrat(
                                    fontSize: sizer.w(48),
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: sizer.w(200),
                            height: 1,
                            color: AppColor.borderColor.withValues(alpha: 0.3),
                            margin: EdgeInsets.symmetric(vertical: sizer.h(10)),
                          ),
                          MyMontserratText(
                            text: L10n.tr.availableBalance,
                            fontSize: sizer.w(14),
                            color: AppColor.textGrey,
                            fontWeight: FontWeight.w400,
                          ),
                          Obx(
                            () => MyMontserratText(
                              text:
                                  '${walletController.balance.value.toStringAsFixed(2)}ï·¼',
                              fontSize: sizer.w(14),
                              color: AppColor.black,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(
                            height: sizer.h(
                              widget.origin == 'withdraw' ? 10 : 40,
                            ),
                          ),
                          widget.origin == 'withdraw'
                              ? const SizedBox.shrink()
                              : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  _buildQuickAmountButton(100, sizer),
                                  SizedBox(width: sizer.w(15)),
                                  _buildQuickAmountButton(500, sizer),
                                  SizedBox(width: sizer.w(15)),
                                  _buildQuickAmountButton(1000, sizer),
                                ],
                              ),
                        ],
                      ),
                    ),
                    SizedBox(height: sizer.h(20)),
                    ReusableButton(
                      onTap:
                          widget.origin == 'withdraw'
                              ? () {
                                if (walletController.balance.value <
                                    double.parse(amountController.text)) {
                                  Fluttertoast.showToast(
                                    msg: "Insufficient balance",
                                  );
                                } else {
                                  context.pop();
                                  Fluttertoast.showToast(
                                    msg: "work in progress",
                                  );
                                }
                              }
                              : () {
                                walletController.addMoney(context);
                              },
                      text:
                          widget.origin == 'withdraw'
                              ? L10n.tr.withdraw
                              : L10n.tr.addMoney,
                      backgroundColor: AppColor.primaryColor2,
                      textColor: AppColor.white,
                    ),
                    SizedBox(height: sizer.h(20)),
                  ],
                ),
              ),
            ),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
    );
  }

  Widget _buildQuickAmountButton(int amount, AppSizer sizer) {
    return Obx(() {
      final isSelected =
          walletController.inputAmount.value == amount.toString();
      return GestureDetector(
        onTap: () {
          final value = amount.toString();
          walletController.inputAmount.value = value;
          amountController.text = value;
          amountController.selection = TextSelection.fromPosition(
            TextPosition(offset: value.length),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(20),
            vertical: sizer.h(12),
          ),
          decoration: BoxDecoration(
            color: isSelected ? AppColor.primaryColor2 : AppColor.white,
            borderRadius: BorderRadius.circular(sizer.w(12)),
            border: Border.all(
              color:
                  isSelected
                      ? AppColor.primaryColor2
                      : AppColor.borderColor.withValues(alpha: 0.3),
              width: 1.5,
            ),
            boxShadow:
                isSelected
                    ? [
                      BoxShadow(
                        color: AppColor.primaryColor2.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ]
                    : [],
          ),
          child: MyMontserratText(
            text: '$amount ï·¼',
            fontSize: sizer.w(16),
            fontWeight: FontWeight.w600,
            color: isSelected ? AppColor.white : AppColor.black,
          ),
        ),
      );
    });
  }
}
