import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:okcredit/screens/security/mpin_screen.dart';
// VERIFY THIS PATH
import '../../models/contact.dart';
import '../../models/transaction.dart';
import '../../utils/date_helpers.dart';
import '../../widgets/illustrations.dart';

class CustomerDetailScreen extends StatefulWidget {
  final Contact contact;
  const CustomerDetailScreen({super.key, required this.contact});

  @override
  State<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends State<CustomerDetailScreen> {
  double _currentAmount = 0.0;
  String _currentAmountString = "0";
  DateTime _selectedDate = DateTime.now();
  String? _note;
  bool _showCalculator = false;
  TransactionType? _transactionType;

  @override
  void initState() {
    super.initState();
    widget.contact.transactions.sort((a, b) => b.date.compareTo(a.date));
  }

  void _onNumberTap(String number) {
    setState(() {
      if (_currentAmountString == "0") {
        _currentAmountString = number;
      } else {
        _currentAmountString += number;
      }
      _currentAmount = double.tryParse(_currentAmountString) ?? 0.0;
    });
  }

  void _onDecimalTap() {
    setState(() {
      if (!_currentAmountString.contains(".")) {
        _currentAmountString += ".";
      }
    });
  }

  void _onBackspaceTap() {
    setState(() {
      if (_currentAmountString.length > 1) {
        _currentAmountString = _currentAmountString.substring(
          0,
          _currentAmountString.length - 1,
        );
      } else {
        _currentAmountString = "0";
      }
      _currentAmount = double.tryParse(_currentAmountString) ?? 0.0;
    });
  }

  void _resetTransactionInputs() {
    setState(() {
      _currentAmount = 0.0;
      _currentAmountString = "0";
      _selectedDate = DateTime.now();
      _note = null;
      _transactionType = null;
      _showCalculator = false;
    });
  }

  void _addTransaction() {
    if (_currentAmount <= 0 || _transactionType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount.')),
      );
      return;
    }
    final newTransaction = Transaction(
      id: UniqueKey().toString(),
      amount: _currentAmount,
      type: _transactionType!,
      date: _selectedDate,
      note: _note,
    );
    setState(() {
      widget.contact.transactions.add(newTransaction);
      widget.contact.transactions.sort((a, b) => b.date.compareTo(a.date));
    });
    _resetTransactionInputs();
  }

  void _deleteTransaction(Transaction tx) async {
    final bool? isDeletionConfirmed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MpinScreen(
          mpinTitle: 'Delete Transaction',
          mpinReason: 'Enter your 4-digit MPIN to delete this transaction.',
        ),
      ),
    );
    if (isDeletionConfirmed == true && mounted) {
      setState(() => widget.contact.transactions.remove(tx));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transaction deleted successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _deleteContact() async {
    final bool? isDeletionConfirmed = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MpinScreen(
          mpinTitle: 'Delete Contact',
          mpinReason:
              'Enter your 4-digit MPIN to delete this contact permanently.',
        ),
      ),
    );
    if (isDeletionConfirmed == true && mounted) {
      Navigator.pop(context, 'DELETE_CONTACT');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.contact.name,
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Text(
              'View Profile',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.receipt_long_outlined,
              color: Colors.black54,
            ),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.call_outlined, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: _showCalculator
          ? SingleChildScrollView(child: _buildTransactionInput())
          : _buildTransactionList(),
      bottomNavigationBar: _buildBottomActionButtons(),
    );
  }

  Widget _buildTransactionList() {
    if (widget.contact.transactions.isEmpty) return _buildEmptyState();

    List<Widget> transactionWidgets = [];
    String? lastDateHeader;
    for (var tx in widget.contact.transactions) {
      String currentDateHeader;
      if (isSameDay(tx.date, DateTime.now())) {
        currentDateHeader = 'Today';
      } else if (isSameDay(
        tx.date,
        DateTime.now().subtract(const Duration(days: 1)),
      )) {
        currentDateHeader = 'Yesterday';
      } else {
        currentDateHeader = DateFormat('MMM dd, yyyy').format(tx.date);
      }
      if (currentDateHeader != lastDateHeader) {
        transactionWidgets.add(_buildDateSeparator(currentDateHeader));
        lastDateHeader = currentDateHeader;
      }
      transactionWidgets.add(_buildTransactionBubble(tx));
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: transactionWidgets,
    );
  }

  Widget _buildDateSeparator(String date) => Center(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        date,
        style: const TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    ),
  );

  Widget _buildTransactionBubble(Transaction tx) {
    bool isReceived = tx.type == TransactionType.received;
    return GestureDetector(
      onTap: () => _showTransactionOptionsSheet(tx),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isReceived ? Icons.arrow_downward : Icons.arrow_upward,
                  color: isReceived ? Colors.green : Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  '₹${tx.amount.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  DateFormat('hh:mm a').format(tx.date),
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.check, color: Colors.green, size: 16),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: Text(
                    tx.note ??
                        (isReceived ? 'Amount Received' : 'Amount Given'),
                    style: const TextStyle(color: Colors.black54),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share, size: 16),
                  label: const Text('Share'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showTransactionOptionsSheet(Transaction tx) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.spaceAround,
          children: [
            _buildMoreActionItem(Icons.delete, 'Delete', Colors.red, () {
              Navigator.pop(context);
              _deleteTransaction(tx);
            }),
            _buildMoreActionItem(Icons.edit, 'Edit', Colors.blue, () {}),
            _buildMoreActionItem(Icons.share, 'Share', Colors.green, () {}),
          ],
        ),
      ),
    );
  }

  void _showMoreOptionsSheet() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: WrapAlignment.spaceAround,
          children: [
            _buildMoreActionItem(Icons.delete, 'Delete', Colors.red, () {
              Navigator.pop(context);
              _deleteContact();
            }),
            _buildMoreActionItem(
              Icons.help_outline,
              'Help',
              Colors.blue,
              () {},
            ),
            _buildMoreActionItem(Icons.report, 'Report', Colors.orange, () {}),
            _buildMoreActionItem(Icons.call, 'Call', Colors.green, () {}),
            _buildMoreActionItem(Icons.sms, 'SMS', Colors.lightBlue, () {}),
            _buildMoreActionItem(Icons.message, 'Whatsapp', Colors.teal, () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildMoreActionItem(
    IconData icon,
    String label,
    Color color,
    VoidCallback onTap,
  ) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: SizedBox(
      width: 70,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );

  Widget _buildBottomActionButtons() {
    double balance = widget.contact.balance;
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.receipt_long_outlined,
                    color: Colors.grey.shade600,
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.sms_outlined, color: Colors.grey.shade600),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.call_outlined, color: Colors.grey.shade600),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.message_outlined,
                    color: Colors.grey.shade600,
                  ),
                ),
                IconButton(
                  onPressed: _showMoreOptionsSheet,
                  icon: Icon(Icons.more_horiz, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ListTile(
            title: Text(
              balance > 0
                  ? 'Balance Advance'
                  : (balance < 0 ? 'Balance Due' : 'Balance Settled'),
              style: const TextStyle(fontSize: 14),
            ),
            trailing: Text(
              '₹${balance.abs().toStringAsFixed(0)}',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: balance > 0
                    ? Colors.green
                    : (balance < 0 ? Colors.red : Colors.black),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
            child: Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _transactionType = TransactionType.received;
                        _showCalculator = true;
                      });
                    },
                    icon: const Icon(Icons.arrow_downward, color: Colors.white),
                    label: const Text(
                      'Received',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A7B3E),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _transactionType = TransactionType.given;
                        _showCalculator = true;
                      });
                    },
                    icon: const Icon(Icons.arrow_upward, color: Colors.white),
                    label: const Text(
                      'Given',
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade600,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    final screenHeight = MediaQuery.of(context).size.height;
    final appBarHeight = AppBar().preferredSize.height;
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomNavHeight = 180.0;
    final availableHeight =
        screenHeight - appBarHeight - topPadding - bottomNavHeight;
    return SizedBox(
      height: availableHeight,
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TransactionIllustration(),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'All transactions are totally private & secure.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionInput() => Column(
    children: [
      const SizedBox(height: 20),
      Text(
        '₹$_currentAmountString',
        style: const TextStyle(
          fontSize: 40,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
      const SizedBox(height: 10),
      GestureDetector(
        onTap: () async {
          final DateTime? picked = await showDatePicker(
            context: context,
            initialDate: _selectedDate,
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
            builder: (context, child) => Theme(
              data: ThemeData.light().copyWith(
                colorScheme: const ColorScheme.light(
                  primary: Color(0xFF0A7B3E),
                  onPrimary: Colors.white,
                  onSurface: Colors.black,
                ),
                textButtonTheme: TextButtonThemeData(
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF0A7B3E),
                  ),
                ),
              ),
              child: child!,
            ),
          );
          if (picked != null && picked != _selectedDate) {
            setState(() {
              _selectedDate = picked;
            });
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Date',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
              ),
              Text(
                DateFormat('MMM dd, yyyy').format(_selectedDate),
                style: const TextStyle(fontSize: 16),
              ),
              const Icon(Icons.arrow_drop_down),
            ],
          ),
        ),
      ),
      const SizedBox(height: 15),
      Container(
        height: 60,
        width: 120,
        margin: const EdgeInsets.symmetric(horizontal: 24),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.green.shade700),
          borderRadius: BorderRadius.circular(8),
        ),
        child: TextButton.icon(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Add Images functionality not implemented yet.'),
              ),
            );
          },
          icon: Icon(Icons.add_a_photo, color: Colors.green.shade700),
          label: Text(
            'Add Images',
            style: TextStyle(color: Colors.green.shade700),
          ),
        ),
      ),
      const SizedBox(height: 15),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: TextField(
                  decoration: const InputDecoration(
                    hintText: 'Add Note (Optional)',
                    border: InputBorder.none,
                    prefixIcon: Icon(
                      Icons.add_box_outlined,
                      color: Colors.grey,
                    ),
                    suffixIcon: Icon(Icons.mic, color: Colors.grey),
                  ),
                  onChanged: (value) {
                    _note = value;
                  },
                ),
              ),
            ),
            const SizedBox(width: 10),
            FloatingActionButton(
              mini: true,
              backgroundColor: const Color(0xFF0A7B3E),
              onPressed: _addTransaction,
              child: const Icon(Icons.check, color: Colors.white),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      _buildCalculatorGrid(),
    ],
  );

  Widget _buildCalculatorGrid() {
    final List<String> keys = [
      '1',
      '2',
      '3',
      '4',
      '5',
      '6',
      '7',
      '8',
      '9',
      '.',
      '0',
      '⌫',
    ];

    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.2,
          crossAxisSpacing: 1,
          mainAxisSpacing: 1,
        ),
        itemCount: keys.length,
        itemBuilder: (context, index) {
          final key = keys[index];
          VoidCallback? onPressed;
          Widget keyWidget;

          if (RegExp(r'^[0-9.]$').hasMatch(key)) {
            onPressed = () => key == '.' ? _onDecimalTap() : _onNumberTap(key);
            keyWidget = Text(
              key,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
            );
          } else if (key == '⌫') {
            onPressed = _onBackspaceTap;
            keyWidget = const Icon(Icons.backspace_outlined, size: 24);
          } else {
            keyWidget = const SizedBox(); // Should not happen
          }

          return InkWell(
            onTap: onPressed,
            child: Container(
              color: Colors.grey.shade50,
              child: Center(child: keyWidget),
            ),
          );
        },
      ),
    );
  }
}
