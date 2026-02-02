import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class AddMoneyScreen extends StatelessWidget {
  const AddMoneyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final walletController = Get.find<WalletController>();

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title: 'Add Money',
        leadingIcon: Icon(
          Icons.arrow_back,
          color: AppColor.black,
          size: sizer.w(24),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Obx(
                      () => Text(
                        walletController.inputAmount.value,
                        style: GoogleFonts.montserrat(
                          fontSize: sizer.w(48),
                          fontWeight: FontWeight.w700,
                          color: AppColor.black,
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
                  color: AppColor.borderColor.withOpacity(0.3),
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
          _buildNumericKeypad(sizer, walletController),
        ],
      ),
    );
  }

  Widget _buildNumericKeypad(AppSizer sizer, WalletController controller) {
    return Container(
      color: Color(0xFF424242),
      padding: EdgeInsets.only(bottom: sizer.h(20), top: sizer.h(10)),
      child: Column(
        children: [
          SizedBox(height: sizer.h(10)),
          _buildRow(['1', '2', '3'], sizer, controller),
          _buildRow(['4', '5', '6'], sizer, controller),
          _buildRow(['7', '8', '9'], sizer, controller),
          _buildLastRow(sizer, controller),
          SizedBox(height: sizer.h(10)),
          GestureDetector(
            onTap: () {
              controller.addMoney();
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: sizer.w(16)),
              height: sizer.h(50),
              decoration: BoxDecoration(
                color: Color(0xFF6B6B6B),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
    List<String> keys,
    AppSizer sizer,
    WalletController controller,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: sizer.h(5),
        horizontal: sizer.w(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: keys.map((key) => _buildKey(key, sizer, controller)).toList(),
      ),
    );
  }

  Widget _buildLastRow(AppSizer sizer, WalletController controller) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: sizer.h(5),
        horizontal: sizer.w(8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildKey('+ * #', sizer, controller, isSpecial: true),
          _buildKey('0', sizer, controller),
          _buildKey('backspace', sizer, controller, isIcon: true),
        ],
      ),
    );
  }

  Widget _buildKey(
    String label,
    AppSizer sizer,
    WalletController controller, {
    bool isIcon = false,
    bool isSpecial = false,
  }) {
    return GestureDetector(
      onTap: () {
        if (isIcon) {
          controller.onBackspace();
        } else if (!isSpecial) {
          controller.onKeyTap(label);
        }
      },
      child: Container(
        width: sizer.w(110),
        height: sizer.h(50),
        decoration: BoxDecoration(
          color: Color(0xFF6B6B6B),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child:
              isIcon
                  ? Icon(
                    Icons.backspace_outlined,
                    color: Colors.white,
                    size: sizer.w(20),
                  )
                  : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        label,
                        style: GoogleFonts.montserrat(
                          color: Colors.white,
                          fontSize: sizer.w(20),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      if (label != '1' && !isSpecial && label != '0')
                        Text(
                          _getSubText(label),
                          style: GoogleFonts.montserrat(
                            color: Colors.white,
                            fontSize: sizer.w(8),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                    ],
                  ),
        ),
      ),
    );
  }

  String _getSubText(String label) {
    switch (label) {
      case '2':
        return 'A B C';
      case '3':
        return 'D E F';
      case '4':
        return 'G H I';
      case '5':
        return 'J K L';
      case '6':
        return 'M N O';
      case '7':
        return 'P Q R S';
      case '8':
        return 'T U V';
      case '9':
        return 'W X Y Z';
      default:
        return '';
    }
  }
}
