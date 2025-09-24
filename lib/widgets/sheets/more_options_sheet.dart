import 'package:flutter/material.dart';

class MoreOptionsSheet extends StatelessWidget {
  const MoreOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Wrap(
          spacing: 16,
          runSpacing: 24,
          children: const [
            MoreOptionItem(icon: Icons.account_balance_wallet_outlined, label: 'Account'),
            MoreOptionItem(icon: Icons.person_outline, label: 'Profile'),
            MoreOptionItem(icon: Icons.help_outline, label: 'Help'),
            MoreOptionItem(icon: Icons.settings_outlined, label: 'Settings'),
            MoreOptionItem(icon: Icons.receipt_long_outlined, label: 'Bills'),
            MoreOptionItem(icon: Icons.inventory_2_outlined, label: 'Stock\nManagement',),
            MoreOptionItem(icon: Icons.star_outline, label: 'My Plan'),
            MoreOptionItem(icon: Icons.devices_outlined, label: 'Multi Device'),
          ],
        ),
      ),
    );
  }
}

class MoreOptionItem extends StatelessWidget {
  final IconData icon;
  final String label;
  const MoreOptionItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 40 - (16 * 3)) / 4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 28, color: Colors.grey.shade700),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade800),
          ),
        ],
      ),
    );
  }
}
