import 'package:intl/intl.dart';
import '../../utils/date_helpers.dart';
import 'transaction.dart';

class Contact {
  final String id;
  final String name;
  final String phone;
  List<Transaction> transactions;

  Contact({
    required this.id,
    required this.name,
    required this.phone,
    List<Transaction>? transactions,
  }) : transactions = transactions ?? [];

  
  double get balance {
    double totalReceived = transactions
        .where((t) => t.type == TransactionType.received)
        .fold(0.0, (sum, item) => sum + item.amount);
    double totalGiven = transactions
        .where((t) => t.type == TransactionType.given)
        .fold(0.0, (sum, item) => sum + item.amount);
    return totalReceived - totalGiven;
  }


  String getLatestTransactionSummary() {
    if (transactions.isEmpty) {
      return 'No transactions yet';
    }
    
    transactions.sort((a, b) => b.date.compareTo(a.date));
    final latestTx = transactions.first;
    String type = latestTx.type == TransactionType.received
        ? 'Payment Added'
        : 'Payment Given';
    String datePart;

    if (isSameDay(latestTx.date, DateTime.now())) {
      datePart = 'Today';
    } else if (isSameDay(
      latestTx.date,
      DateTime.now().subtract(const Duration(days: 1)),
    )) {
      datePart = 'Yesterday';
    } else {
      datePart = DateFormat('dd MMM, yyyy').format(latestTx.date);
    }
    return '₹${latestTx.amount.toStringAsFixed(0)} $type $datePart';
  }
}
