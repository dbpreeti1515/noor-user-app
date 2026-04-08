import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CustomerWalletScreen extends StatefulWidget {
  const CustomerWalletScreen({super.key});

  @override
  State<CustomerWalletScreen> createState() => _CustomerWalletScreenState();
}

class _CustomerWalletScreenState extends State<CustomerWalletScreen> {
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final walletController = Get.put(WalletController());
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title: L10n.tr.wallet,
        leadingIcon: Icon(
          Icons.arrow_back,
          color: AppColor.black,
          size: sizer.w(24),
        ),
      ),
      body: SmartRefresher(
        enablePullDown: true,
        enablePullUp: false,
        controller: _refreshController,
        header: CustomHeader(
          height: 90,
          builder: (_, __) {
            return Center(
              child: Lottie.asset(AppJson.refreshTruck, height: 70),
            );
          },
        ),
        onRefresh: () async {
          bool success = await walletController.refreshWallet();
          if (success) {
            _refreshController.refreshCompleted();
          } else {
            _refreshController.refreshFailed();
          }
        },
        child: ListView(
          shrinkWrap: true,
          padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
          children: [
            SizedBox(height: sizer.h(20)),
            _buildBalanceCard(sizer, walletController),
            SizedBox(height: sizer.h(20)),
            Row(
              children: [
                Expanded(
                  child: ReusableButton2(
                    onTap: () {
                      context.pushNamed(
                        RouteConstants.customerAddMoneyScreen,
                        extra: {'origin': 'withdraw'},
                      );
                    },
                    text: L10n.tr.withdraw,
                    textColor: AppColor.greenText,
                    buttonColor: Color(0xFFE8F5E9),
                    borderRadius: 10,
                    height: sizer.h(46),
                  ),
                ),
                SizedBox(width: sizer.w(15)),
                Expanded(
                  child: ReusableButton2(
                    onTap: () {
                      context.pushNamed(RouteConstants.customerAddMoneyScreen);
                    },
                    text: L10n.tr.addMoney,
                    textColor: AppColor.white,
                    buttonColor: AppColor.greenText,
                    borderRadius: 10,
                    height: sizer.h(46),
                  ),
                ),
              ],
            ),
            SizedBox(height: sizer.h(30)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyMontserratText(
                  text: L10n.tr.transaction,
                  fontSize: sizer.w(16),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                ),
                GestureDetector(
                  onTap: () {
                    // context.pushNamed(AppRoutes.seeAllTransactions);
                  },
                  child: MyMontserratText(
                    text: L10n.tr.seeAll,
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w500,
                    color: AppColor.greenText,
                  ),
                ),
              ],
            ),
            SizedBox(height: sizer.h(15)),
            Obx(
              () => ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: walletController.transactions.length,
                separatorBuilder:
                    (context, index) => Divider(
                      color: AppColor.borderColor.withValues(alpha: 0.2),
                    ),
                itemBuilder: (context, index) {
                  final tx = walletController.transactions[index];
                  return _buildTransactionItem(sizer, tx);
                },
              ),
            ),
            SizedBox(height: sizer.h(20)),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
    );
  }

  Widget _buildBalanceCard(AppSizer sizer, WalletController controller) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: sizer.h(20)),
      decoration: BoxDecoration(
        color: AppColor.containerColor2.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColor.borderColor.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Icon(
            Icons.account_balance_wallet,
            color: AppColor.greenText,
            size: sizer.w(30),
          ),
          SizedBox(height: sizer.h(4)),
          MyMontserratText(
            text: L10n.tr.myAvailableBalance,
            fontSize: sizer.w(14),
            color: AppColor.greenText,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: sizer.h(2)),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MyMontserratText(
                  text: controller.balance.value.toStringAsFixed(2),
                  fontSize: sizer.w(32),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(width: sizer.w(4)),
                MyMontserratText(
                  text: '﷼',
                  fontSize: sizer.w(32),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                ),
              ],
            ),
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
        iconData = Icons.arrow_outward;
        iconColor = Colors.orange;
        amountColor = AppColor.black;
        sign = '+';
        break;
      case TransactionType.penalty:
        iconData = Icons.call_made;
        iconColor = Colors.red;
        amountColor = Colors.red;
        sign = '-';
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
          Icon(iconData, color: iconColor, size: sizer.w(20)),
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
