import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class WalletController extends GetxController {
  var balance = 110.00.obs;
  final RefreshController refreshController = RefreshController(
    initialRefresh: false,
  );
  var transactions =
      <TransactionModel>[
        TransactionModel(
          title: 'Money Withdraws',
          date: '01/07/2025',
          amount: 110.00,
          isAddition: true,
          type: TransactionType.withdraw,
        ),
        TransactionModel(
          title: 'Penalty',
          date: '02/07/2025',
          amount: -110.00,
          isAddition: false,
          type: TransactionType.penalty,
        ),
        TransactionModel(
          title: 'Add Money',
          date: '15/06/2025',
          amount: -110.00,
          isAddition: false,
          type: TransactionType.addMoney,
        ),
        TransactionModel(
          title: 'Money Withdraws',
          date: '01/07/2025',
          amount: 110.00,
          isAddition: true,
          type: TransactionType.withdraw,
        ),
        TransactionModel(
          title: 'Penalty',
          date: '02/07/2025',
          amount: -110.00,
          isAddition: false,
          type: TransactionType.penalty,
        ),
        TransactionModel(
          title: 'Add Money',
          date: '15/06/2025',
          amount: -110.00,
          isAddition: false,
          type: TransactionType.addMoney,
        ),
        TransactionModel(
          title: 'Payout',
          date: '15/06/2025',
          amount: -110.00,
          isAddition: false,
          type: TransactionType.payout,
        ),
        TransactionModel(
          title: 'Payout',
          date: '15/06/2025',
          amount: -20.00,
          isAddition: false,
          type: TransactionType.payout,
        ),
      ].obs;

  var inputAmount = "110.00".obs;

  void onKeyTap(String value) {
    if (inputAmount.value == "0" || inputAmount.value == "0.00") {
      inputAmount.value = value;
    } else {
      inputAmount.value += value;
    }
  }

  void onBackspace() {
    if (inputAmount.value.isNotEmpty) {
      inputAmount.value = inputAmount.value.substring(
        0,
        inputAmount.value.length - 1,
      );
    }
    if (inputAmount.value.isEmpty) {
      inputAmount.value = "0";
    }
  }

  void addMoney(BuildContext context) {
    double? amount = double.tryParse(inputAmount.value);
    if (amount != null && amount > 0) {
      balance.value += amount;
      transactions.insert(
        0,
        TransactionModel(
          title: 'Add Money',
          date: '30/01/2026', // Current date simulation
          amount: amount,
          isAddition: true,
          type: TransactionType.addMoney,
        ),
      );
      inputAmount.value = "0.00"; // Reset after success
      context.pop();
    }
  }

  Future<void> refreshWallet() async {
    try {
      await Future.delayed(Duration(seconds: 1));
      balance.refresh();
      transactions.refresh();
      refreshController.refreshCompleted();
    } catch (e) {
      refreshController.refreshFailed();
    }
  }
}

enum TransactionType {
  withdraw,
  penalty,
  addMoney,
  payout,
  revenue,
  expense,
  netProfit,
}

class TransactionModel {
  final String title;
  final String date;
  final double amount;
  final bool isAddition;
  final TransactionType type;

  TransactionModel({
    required this.title,
    required this.date,
    required this.amount,
    required this.isAddition,
    required this.type,
  });
}
