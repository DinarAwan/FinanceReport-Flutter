import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../transaction/models/transaction_model.dart';
import '../../transaction/providers/transaction_provider.dart';
import '../../transaction/widgets/transaction_list.dart';

class AdminReportScreen extends ConsumerWidget {
  const AdminReportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

    final balance = totalIncome - totalExpense;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Admin Reports',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text('Laporan semua transaksi dari semua user.'),
          const SizedBox(height: 24),

          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              _ReportBox(
                title: 'Total Income',
                value: formatRupiah(totalIncome),
                icon: Icons.trending_up,
              ),
              _ReportBox(
                title: 'Total Expense',
                value: formatRupiah(totalExpense),
                icon: Icons.trending_down,
              ),
              _ReportBox(
                title: 'Balance',
                value: formatRupiah(balance),
                icon: Icons.account_balance_wallet,
              ),
              _ReportBox(
                title: 'Transactions',
                value: transactions.length.toString(),
                icon: Icons.receipt_long,
              ),
            ],
          ),

          const SizedBox(height: 32),

          Text(
            'All Transaction History',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),

          TransactionList(
            transactions: transactions,
          ),
        ],
      ),
    );
  }
}

class _ReportBox extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _ReportBox({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 260,
      child: Card(
        elevation: 0,
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).dividerColor,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              CircleAvatar(
                child: Icon(icon),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title),
                    const SizedBox(height: 6),
                    Text(
                      value,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}