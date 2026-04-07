import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

// Controller managing the user's wallet balance and transactions
class WalletController extends GetxController {
  //------------------------------------------variables & observables---------------------
  final RxDouble balance = 110.00.obs;
  final RxString inputAmount = "0.00".obs;
  final RxList<TransactionModel> transactions =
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

  //------------------------------------------ui related methods--------------------------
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

  //------------------------------------------business logic functions--------------------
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
      inputAmount.value = "0.00";
      context.pop();
    }
  }

  Future<bool> refreshWallet() async {
    try {
      await Future.delayed(const Duration(seconds: 1));
      balance.refresh();
      transactions.refresh();
      return true;
    } catch (e) {
      return false;
    }
  }
}

//------------------------------------------models & enums------------------------------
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






