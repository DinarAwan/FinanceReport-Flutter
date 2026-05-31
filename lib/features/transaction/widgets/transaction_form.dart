import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../auth/providers/auth_provider.dart';
import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';

class TransactionForm extends ConsumerStatefulWidget {
  final TransactionType type;

  const TransactionForm({
    super.key,
    required this.type,
  });

  @override
  ConsumerState<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends ConsumerState<TransactionForm> {
  final formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  final descriptionController = TextEditingController();

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    categoryController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void handleSubmit() {
    if (!formKey.currentState!.validate()) return;

    final auth = ref.read(authProvider);
    final amount = double.tryParse(amountController.text) ?? 0;

    final transaction = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      amount: amount,
      category: categoryController.text.trim(),
      description: descriptionController.text.trim(),
      type: widget.type,
      createdAt: DateTime.now(),
      userEmail: auth.user?.email ?? '-',
    );

    ref.read(transactionProvider.notifier).addTransaction(transaction);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.type == TransactionType.income
              ? 'Income berhasil ditambahkan'
              : 'Expense berhasil ditambahkan',
        ),
      ),
    );

    titleController.clear();
    amountController.clear();
    categoryController.clear();
    descriptionController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final isIncome = widget.type == TransactionType.income;

    return Form(
      key: formKey,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Title wajib diisi';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Amount',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Amount wajib diisi';
                }

                final amount = double.tryParse(value);

                if (amount == null || amount <= 0) {
                  return 'Amount harus berupa angka lebih dari 0';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: categoryController,
              decoration: InputDecoration(
                labelText: isIncome ? 'Income Category' : 'Expense Category',
                hintText: isIncome ? 'Salary, Bonus, Freelance' : 'Food, Transport, Bills',
                border: const OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Category wajib diisi';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: handleSubmit,
                child: Text(
                  isIncome ? 'Save Income' : 'Save Expense',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}