enum TransactionType {
  income,
  expense,
}

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final String category;
  final String description;
  final TransactionType type;
  final DateTime createdAt;
  final String userEmail;

  const TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.description,
    required this.type,
    required this.createdAt,
    required this.userEmail,
  });
}