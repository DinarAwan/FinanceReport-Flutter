import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/utils/currency_formatter.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/dashboard_provider.dart';
import '../widgets/summary_card.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final summary = ref.watch(adminDashboardProvider);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Admin Dashboard',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text('Login sebagai: ${auth.user?.email}'),
          const SizedBox(height: 24),

          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: 3,
            children: [
              SummaryCard(
                title: 'Total Users',
                value: summary.totalUsers.toString(),
                icon: Icons.people,
              ),
              SummaryCard(
                title: 'Total Transactions',
                value: summary.totalTransactions.toString(),
                icon: Icons.receipt_long,
              ),
              SummaryCard(
                title: 'Total Income',
                value: formatRupiah(summary.totalIncome),
                icon: Icons.trending_up,
              ),
              SummaryCard(
                title: 'Total Expense',
                value: formatRupiah(summary.totalExpense),
                icon: Icons.trending_down,
              ),
            ],
          ),
        ],
      ),
    );
  }
}