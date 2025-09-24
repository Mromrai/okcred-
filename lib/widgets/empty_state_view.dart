import 'package:flutter/material.dart';
import 'illustrations.dart';

class EmptyStateView extends StatelessWidget {
  final bool isCustomer;
  final String title;
  final String buttonText;
  final VoidCallback onAdd;

  const EmptyStateView({
    super.key,
    required this.isCustomer,
    required this.title,
    required this.buttonText,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF7F7F7),
      width: double.infinity,
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              isCustomer
                  ? const CustomerIllustration()
                  : const SupplierIllustration(),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add, color: Color(0xFF0A7B3E)),
                label: Text(
                  buttonText,
                  style: const TextStyle(color: Color(0xFF0A7B3E)),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade100,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
