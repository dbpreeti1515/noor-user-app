import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/transaction_history_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(TransactionHistoryController());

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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              sizer.w(17),
              sizer.h(20),
              sizer.w(17),
              sizer.h(10),
            ),
            child: MyMontserratText(
              text: L10n.tr.transaction,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w600,
              color: AppColor.black,
            ),
          ),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return Center(child: _buildShimmer(sizer));
              }
              return NotificationListener<ScrollNotification>(
                onNotification: (ScrollNotification scrollInfo) {
                  if (scrollInfo.metrics.pixels ==
                      scrollInfo.metrics.maxScrollExtent) {
                    controller.loadTransactions();
                  }
                  return true;
                },
                child: RefreshIndicator(
                  color: AppColor.primaryColor2,
                  onRefresh: controller.refreshTransactions,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
                    itemCount:
                        controller.allTransactions.length +
                        (controller.hasMore.value ? 1 : 0),
                    separatorBuilder:
                        (context, index) => Divider(
                          color: AppColor.borderColor.withValues(alpha: 0.2),
                        ),
                    itemBuilder: (context, index) {
                      if (index == controller.allTransactions.length) {
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: sizer.h(20),
                            ),
                            child: CircularProgressIndicator(),
                          ),
                        );
                      }
                      final tx = controller.allTransactions[index];
                      return _buildTransactionItem(sizer, tx);
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionItem(AppSizer sizer, TransactionModel tx) {
    IconData iconData;
    Color iconColor;
    Color amountColor;
    String sign;

    switch (tx.type) {
      case TransactionType.withdraw:
        iconData = Icons.call_made;
        iconColor = Color(0xFFFBC02D);
        amountColor = AppColor.black;
        sign = '+';
        break;
      case TransactionType.penalty:
        iconData = Icons.call_made;
        iconColor = Colors.red;
        amountColor = Colors.red;
        sign = '-';
        break;
      case TransactionType.revenue:
      case TransactionType.netProfit:
        iconData = Icons.call_received;
        iconColor = AppColor.greenText;
        amountColor = AppColor.greenText;
        sign = '+';
        break;
      default:
        iconData = Icons.call_received;
        iconColor = AppColor.greenText;
        amountColor = AppColor.greenText;
        sign = '-';
    }

    return Padding(
      padding: EdgeInsets.symmetric(vertical: sizer.h(8)),
      child: Row(
        children: [
          Transform.rotate(
            angle: 0,
            child: Icon(iconData, color: iconColor, size: sizer.w(20)),
          ),
          SizedBox(width: sizer.w(15)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: tx.title,
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGrey,
                ),
                MyMontserratText(
                  text: tx.date,
                  fontSize: sizer.w(12),
                  color: AppColor.textGrey.withValues(alpha: 0.6),
                ),
              ],
            ),
          ),
          Row(
            children: [
              MyMontserratText(
                text: sign + tx.amount.abs().toStringAsFixed(2),
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: amountColor,
              ),
              SizedBox(width: sizer.w(2)),
              MyMontserratText(
                text: '﷼',
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: amountColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

Widget _buildShimmer(AppSizer sizer) {
  return ListView.separated(
    padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
    itemCount: 10,
    separatorBuilder: (context, index) => SizedBox(height: sizer.w(11)),
    itemBuilder:
        (context, index) => Container(
          height: sizer.w(75),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(sizer.w(11)),
          ),
        ),
  );
}
