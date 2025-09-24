import 'package:flutter/material.dart';

class MyPlansScreen extends StatefulWidget {
  const MyPlansScreen({super.key});

  @override
  State<MyPlansScreen> createState() => _MyPlansScreenState();
}

class _MyPlansScreenState extends State<MyPlansScreen> {
  String _selectedPlan = 'Basic Plan';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My plans', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            PlanCard(
              title: 'Basic Plan',
              tagText: 'Active Plan',
              tagColor: Colors.green,
              price: 'Free',
              isSelected: _selectedPlan == 'Basic Plan',
              features: const [
                FeatureListItem(
                  icon: Icons.sms_outlined,
                  text: 'Send transaction SMS from your phone (SIM)',
                ),
                FeatureListItem(
                  icon: Icons.ad_units_outlined,
                  text: 'Contains Ads',
                ),
              ],
              onSelect: () => setState(() => _selectedPlan = 'Basic Plan'),
            ),
            const SizedBox(height: 16),
            PlanCard(
              title: 'Ads Free++',
              tagText: 'Recommended Plan',
              tagColor: Colors.orange,
              price: '₹75 for 30 days',
              isSelected: _selectedPlan == 'Ads Free++',
              features: const [
                FeatureListItem(
                  icon: Icons.no_encryption_gmailerrorred_outlined,
                  text: 'No Ads',
                ),
                FeatureListItem(
                  icon: Icons.devices_outlined,
                  text:
                      'Multi device enabled, Login with same OkCredit number on multiple devices',
                ),
                FeatureListItem(
                  icon: Icons.receipt_long_outlined,
                  text: 'Create Bills (Normal Bills, GST Bills)',
                ),
                FeatureListItem(
                  icon: Icons.group_off_outlined,
                  text: 'View Defaulters',
                ),
                FeatureListItem(
                  icon: Icons.support_agent_outlined,
                  text: 'Priority customer support',
                ),
                FeatureListItem(
                  icon: Icons.history_outlined,
                  text: 'Lifetime access to all transaction bills',
                ),
                FeatureListItem(
                  icon: Icons.computer_outlined,
                  text: 'Access on computer/desktop',
                ),
                FeatureListItem(
                  icon: Icons.inventory_2_outlined,
                  text: 'Manage Stocks (Add items with transactions)',
                ),
              ],
              onSelect: () => setState(() => _selectedPlan = 'Ads Free++'),
            ),
            const SizedBox(height: 16),
            PlanCard(
              title: 'Premium',
              price: '₹99 for 30 days',
              isSelected: _selectedPlan == 'Premium',
              features: const [
                FeatureListItem(
                  icon: Icons.star_outline,
                  text: 'All benefits for Ads Free++',
                ),
                FeatureListItem(
                  icon: Icons.sms_outlined,
                  text: 'Unlimited transaction SMS from OkCredit',
                ),
              ],
              onSelect: () => setState(() => _selectedPlan = 'Premium'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
          }
        },
        selectedItemColor: const Color(0xFF0A7B3E),
        unselectedItemColor: Colors.grey.shade600,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'Ledger',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.my_library_books_outlined),
            label: 'My Plan',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.more_horiz), label: 'More'),
        ],
      ),
    );
  }
}

class PlanCard extends StatelessWidget {
  final String title;
  final String? tagText;
  final Color? tagColor;
  final String price;
  final bool isSelected;
  final List<FeatureListItem> features;
  final VoidCallback onSelect;

  const PlanCard({
    super.key,
    required this.title,
    this.tagText,
    this.tagColor,
    required this.price,
    required this.isSelected,
    required this.features,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelect,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF0A7B3E) : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                if (tagText != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: tagColor?.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: tagColor ?? Colors.transparent),
                    ),
                    child: Text(
                      tagText!,
                      style: TextStyle(
                        color: tagColor,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                const Spacer(),
                Radio<bool>(
                  value: true,
                  groupValue: isSelected,
                  onChanged: (value) => onSelect(),
                  activeColor: const Color(0xFF0A7B3E),
                ),
              ],
            ),
            Text(price, style: TextStyle(color: Colors.grey.shade600)),
            if (features.isNotEmpty) const Divider(height: 24),
            ...features,
          ],
        ),
      ),
    );
  }
}

class FeatureListItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const FeatureListItem({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade700, size: 20),
          const SizedBox(width: 16),
          Expanded(
            child: Text(text, style: TextStyle(color: Colors.grey.shade800)),
          ),
        ],
      ),
    );
  }
}
