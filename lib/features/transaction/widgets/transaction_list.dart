import 'package:flutter/material.dart';

import '../../../core/utils/currency_formatter.dart';
import '../models/transaction_model.dart';

class TransactionList extends StatelessWidget {
  final List<TransactionModel> transactions;

  const TransactionList({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    if (transactions.isEmpty) {
      return const Text('Belum ada transaksi.');
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: transactions.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final transaction = transactions[index];
        final isIncome = transaction.type == TransactionType.income;

        return Card(
          elevation: 0,
          child: ListTile(
            leading: CircleAvatar(
              child: Icon(
                isIncome ? Icons.trending_up : Icons.trending_down,
              ),
            ),
            title: Text(transaction.title),
            subtitle: Text(
              '${transaction.category} • ${transaction.userEmail}',
            ),
            trailing: Text(
              formatRupiah(transaction.amount),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isIncome ? Colors.green : Colors.red,
              ),
            ),
          ),
        );
      },
    );
  }
}