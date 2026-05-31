import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_provider.dart';
import '../../transaction/models/transaction_model.dart';
import '../../transaction/providers/transaction_provider.dart';
import '../models/dashboard_summary_model.dart';

final adminDashboardProvider = Provider<AdminDashboardSummary>((ref) {
  final transactionState = ref.watch(transactionProvider);
  final transactions = transactionState.transactions;

  final totalIncome = transactions
      .where((transaction) => transaction.type == TransactionType.income)
      .fold<double>(
        0,
        (total, transaction) => total + transaction.amount,
      );

  final totalExpense = transactions
      .where((transaction) => transaction.type == TransactionType.expense)
      .fold<double>(
        0,
        (total, transaction) => total + transaction.amount,
      );

  final uniqueUsers = transactions.map((transaction) => transaction.userEmail).toSet();

  return AdminDashboardSummary(
    totalUsers: uniqueUsers.length,
    totalTransactions: transactions.length,
    totalIncome: totalIncome,
    totalExpense: totalExpense,
  );
});

final userDashboardProvider = Provider<UserDashboardSummary>((ref) {
  final auth = ref.watch(authProvider);
  final transactionState = ref.watch(transactionProvider);

  final userEmail = auth.user?.email;

  final userTransactions = transactionState.transactions
      .where((transaction) => transaction.userEmail == userEmail)
      .toList();

  final totalIncome = userTransactions
      .where((transaction) => transaction.type == TransactionType.income)
      .fold<double>(
        0,
        (total, transaction) => total + transaction.amount,
      );

  final totalExpense = userTransactions
      .where((transaction) => transaction.type == TransactionType.expense)
      .fold<double>(
        0,
        (total, transaction) => total + transaction.amount,
      );

  return UserDashboardSummary(
    totalIncome: totalIncome,
    totalExpense: totalExpense,
  );
});