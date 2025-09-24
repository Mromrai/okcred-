import 'package:flutter/material.dart';

class CustomerIllustration extends StatelessWidget {
  const CustomerIllustration({super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 150,
    width: 200,
    child: Center(
      child: Image.asset(
        'assets/images/customer_illustration.png',
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.green.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.people_outline,
              size: 80,
              color: Colors.green.shade700,
            ),
          );
        },
      ),
    ),
  );
}

class SupplierIllustration extends StatelessWidget {
  const SupplierIllustration({super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 150,
    width: 200,
    child: Center(
      child: Image.asset(
        'assets/images/supplier_illustration.png',
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.store_mall_directory_outlined,
              size: 80,
              color: Colors.blue.shade700,
            ),
          );
        },
      ),
    ),
  );
}

class TransactionIllustration extends StatelessWidget {
  const TransactionIllustration({super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 180,
    width: 400,
    child: Center(
      child: Image.asset(
        'assets/images/transaction_illustration.png',
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.receipt_long_outlined,
              size: 80,
              color: Colors.grey.shade400,
            ),
          );
        },
      ),
    ),
  );
}
