import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

import 'package:seer_app/utils/components/buttons/text_button.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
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
  void dispose() {
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title: L10n.tr.addMoney,
        leadingIcon: Icon(
          Icons.arrow_back,
          color: AppColor.black,
          size: sizer.w(24),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: IntrinsicWidth(
                          child: TextField(
                            controller: amountController,
                            keyboardType: const TextInputType.numberWithOptions(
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
                            ),
                            onChanged: (value) {
                              walletController.inputAmount.value = value;
                            },
                          ),
                        ),
                      ),
                      SizedBox(width: sizer.w(4)),
                      Text(
                        '﷼',
                        style: GoogleFonts.montserrat(
                          fontSize: sizer.w(48),
                          fontWeight: FontWeight.w700,
                          color: AppColor.black,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: sizer.w(200),
                    height: 1,
                    color: AppColor.borderColor.withValues(alpha: 0.3),
                    margin: EdgeInsets.symmetric(vertical: sizer.h(10)),
                  ),
                  MyMontserratText(
                    text: 'Available balance',
                    fontSize: sizer.w(14),
                    color: AppColor.textGrey,
                    fontWeight: FontWeight.w400,
                  ),
                  Obx(
                    () => MyMontserratText(
                      text:
                          '${walletController.balance.value.toStringAsFixed(1)}﷼',
                      fontSize: sizer.w(14),
                      color: AppColor.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            ReusableButton(
              onTap: () {
                walletController.addMoney(context);
              },
              text: L10n.tr.addMoney,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.white,
            ),
            SizedBox(height: sizer.h(20)),
          ],
        ),
      ),
    );
  }
}
