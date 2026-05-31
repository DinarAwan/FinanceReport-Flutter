import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/transaction_provider.dart';
import '../widgets/transaction_list.dart';

class AdminTransactionScreen extends ConsumerWidget {
  const AdminTransactionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionState = ref.watch(transactionProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'All Transactions',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          const Text(
            'Admin bisa melihat semua income dan expense dari semua user.',
          ),
          const SizedBox(height: 24),
          TransactionList(
            transactions: transactionState.transactions,
          ),
        ],
      ),
    );
  }
}