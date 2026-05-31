import 'package:flutter/material.dart';

import '../models/transaction_model.dart';
import '../widgets/transaction_form.dart';

class UserExpenseScreen extends StatelessWidget {
  const UserExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Add Expense',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text('Tambahkan pengeluaran pribadi kamu.'),
          const SizedBox(height: 24),
          const TransactionForm(
            type: TransactionType.expense,
          ),
        ],
      ),
    );
  }
}