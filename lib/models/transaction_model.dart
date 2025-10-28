// lib/models/transaction_model.dart

class TransactionModel {
  final String description;
  final double amount; // Kita anggap semua dalam IDR (selalu positif)
  final String category;
  final DateTime date;
  final String type; // 'income' atau 'expense'

  TransactionModel({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
    required this.type, // <-- TAMBAHAN
  });
}