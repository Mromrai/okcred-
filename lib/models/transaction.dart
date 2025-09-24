enum TransactionType { received, given }

class Transaction {
  final String id;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String? note;

  Transaction({
    required this.id,
    required this.amount,
    required this.type,
    required this.date,
    this.note,
  });
}
