import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/transaction_model.dart';

class TransactionState {
  final List<TransactionModel> transactions;

  const TransactionState({
    this.transactions = const [],
  });

  TransactionState copyWith({
    List<TransactionModel>? transactions,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
    );
  }
}

final transactionProvider =
    NotifierProvider<TransactionController, TransactionState>(
  TransactionController.new,
);

class TransactionController extends Notifier<TransactionState> {
  @override
  TransactionState build() {
    return TransactionState(
      transactions: [
        TransactionModel(
          id: '1',
          title: 'Gaji Bulanan',
          amount: 3500000,
          category: 'Salary',
          description: 'Gaji bulan ini',
          type: TransactionType.income,
          createdAt: DateTime.now(),
          userEmail: 'user@mail.com',
        ),
        TransactionModel(
          id: '2',
          title: 'Makan',
          amount: 50000,
          category: 'Food',
          description: 'Makan siang',
          type: TransactionType.expense,
          createdAt: DateTime.now(),
          userEmail: 'user@mail.com',
        ),
      ],
    );
  }

  void addTransaction(TransactionModel transaction) {
    state = state.copyWith(
      transactions: [
        transaction,
        ...state.transactions,
      ],
    );
  }

  List<TransactionModel> getByUserEmail(String email) {
    return state.transactions
        .where((transaction) => transaction.userEmail == email)
        .toList();
  }
}