class AdminDashboardSummary {
  final int totalUsers;
  final int totalTransactions;
  final double totalIncome;
  final double totalExpense;

  const AdminDashboardSummary({
    required this.totalUsers,
    required this.totalTransactions,
    required this.totalIncome,
    required this.totalExpense,
  });
}

class UserDashboardSummary {
  final double totalIncome;
  final double totalExpense;

  const UserDashboardSummary({
    required this.totalIncome,
    required this.totalExpense,
  });

  double get balance => totalIncome - totalExpense;
}