import 'package:get/get.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/wallet_controller.dart';

// Controller managing the user's transaction history with pagination
class TransactionHistoryController extends GetxController {
  //------------------------------------------properties----------------------------------
  final int pageSize = 10;

  //------------------------------------------variables & observables---------------------
  final RxList<TransactionModel> allTransactions = <TransactionModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasMore = true.obs;
  int currentPage = 1;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    loadTransactions();
  }

  //------------------------------------------business logic functions--------------------
  Future<void> loadTransactions() async {
    if (isLoading.value || !hasMore.value) return;

    isLoading.value = true;

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Dummy data generation for pagination
    List<TransactionModel> newItems = _generateDummyTransactions(
      currentPage,
      pageSize,
    );

    if (newItems.length < pageSize) hasMore.value = false;

    allTransactions.addAll(newItems);
    currentPage++;
    isLoading.value = false;
  }

  Future<bool> refreshTransactions() async {
    try {
      allTransactions.clear();
      currentPage = 1;
      hasMore.value = true;
      await loadTransactions();
      return true;
    } catch (e) {
      return false;
    }
  }

  //------------------------------------------helper functions----------------------------
  List<TransactionModel> _generateDummyTransactions(int page, int size) {
    if (page == 1) {
      return [
        TransactionModel(
          title: 'Add Money',
          date: '15/06/2025',
          amount: 110.00,
          isAddition: false,
          type: TransactionType.addMoney,
        ),
        TransactionModel(
          title: 'Payout',
          date: '15/06/2025',
          amount: 110.00,
          isAddition: false,
          type: TransactionType.payout,
        ),
        TransactionModel(
          title: 'Payout',
          date: '15/06/2025',
          amount: 20.00,
          isAddition: false,
          type: TransactionType.payout,
        ),
        TransactionModel(
          title: 'Revenue',
          date: '20/06/2025',
          amount: 50.00,
          isAddition: true,
          type: TransactionType.revenue,
        ),
        TransactionModel(
          title: 'Expense',
          date: '22/06/2025',
          amount: 30.00,
          isAddition: false,
          type: TransactionType.expense,
        ),
        TransactionModel(
          title: 'Net Profit',
          date: '30/06/2025',
          amount: 20.00,
          isAddition: true,
          type: TransactionType.netProfit,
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
          amount: 110.00,
          isAddition: false,
          type: TransactionType.penalty,
        ),
      ];
    }

    // For other pages, generate generic items
    return List.generate(size, (index) {
      int itemIndex = ((page - 1) * size) + index;
      return TransactionModel(
        title: 'Transaction $itemIndex',
        date: '01/01/2025',
        amount: 10.0 * (index + 1),
        isAddition: index % 2 == 0,
        type:
            index % 2 == 0 ? TransactionType.revenue : TransactionType.expense,
      );
    });
  }
}






