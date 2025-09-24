// import 'package:flutter/material.dart';
// import '../../models/contact.dart';
// import '../../models/transaction.dart';
// import '../../widgets/empty_state_view.dart';
// import '../../widgets/sheets/more_options_sheet.dart';
// import '../../widgets/sheets/verify_business_sheet.dart';
// import '../plans/my_plans_screen.dart';
// import 'customer_detail_screen.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen>
//     with SingleTickerProviderStateMixin {
//   late TabController _tabController;
//   int _bottomNavIndex = 0;
//   bool _isMoreMenuOpen = false;

//   final List<Contact> _customers = [
//     // Contact(
//     //   id: '1',
//     //   name: 'Yogesh Sharma',
//     //   phone: '1234567890',
//     //   transactions: [
//     //     Transaction(
//     //       id: 't1',
//     //       amount: 5965,
//     //       type: TransactionType.received,
//     //       date: DateTime.now(),
//     //     ),
//     //   ],
//     // ),
//     // Contact(
//     //   id: '2',
//     //   name: 'Anjali Verma',
//     //   phone: '1234567891',
//     //   transactions: [
//     //     Transaction(
//     //       id: 't2',
//     //       amount: 1200,
//     //       type: TransactionType.given,
//     //       date: DateTime.now().subtract(const Duration(days: 1)),
//     //     ),
//     //   ],
//     // ),
//   ];
//   final List<Contact> _suppliers = [
//     // Contact(
//     //   id: 's1',
//     //   name: 'Shree Ram Suppliers',
//     //   phone: '9876543210',
//     //   transactions: [
//     //     Transaction(
//     //       id: 'st1',
//     //       amount: 10000,
//     //       type: TransactionType.given, // You gave them money (a purchase)
//     //       date: DateTime.now(),
//     //     ),
//     //   ],
//     // ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 2, vsync: this);
//     _tabController.addListener(() {
//       if (mounted) setState(() {});
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.removeListener(() {});
//     _tabController.dispose();
//     super.dispose();
//   }

//   // --- Customer Balance Logic ---
//   double get _customerNetBalance =>
//       _customers.fold(0.0, (sum, contact) => sum + contact.balance);

//   String get _customerNetBalanceText {
//     final balance = _customerNetBalance;
//     if (balance > 0) return 'You Pay'; // Customer has to pay you
//     if (balance < 0) return 'You Get'; // You have to get from customer
//     return 'Net Balance';
//   }

//   // --- Supplier Balance Logic ---
//   double get _supplierNetBalance =>
//       _suppliers.fold(0.0, (sum, contact) => sum + contact.balance);

//   String get _supplierNetBalanceText {
//     final balance = _supplierNetBalance;
//     // Note: The logic is reversed for suppliers
//     if (balance > 0) return 'You will give'; // You have to give them money
//     if (balance < 0) return 'You will get'; // You have an advance with them
//     return 'Net Balance';
//   }

//   void _addContact(String name, String phone, bool isCustomer) {
//     final newContact = Contact(
//       id: UniqueKey().toString(),
//       name: name,
//       phone: phone,
//       transactions: [],
//     );
//     setState(() {
//       if (isCustomer) {
//         _customers.insert(0, newContact);
//       } else {
//         _suppliers.insert(0, newContact);
//       }
//     });
//     Navigator.of(context).push(
//       MaterialPageRoute(
//         builder: (context) => CustomerDetailScreen(contact: newContact),
//       ),
//     );
//   }

//   void _showVerifyBusinessSheet() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (context) => const VerifyBusinessSheet(),
//     );
//   }

//   void _showMoreMenu() {
//     setState(() {
//       _isMoreMenuOpen = true;
//       _bottomNavIndex = 2;
//     });
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => const MoreOptionsSheet(),
//     ).whenComplete(() {
//       setState(() {
//         _isMoreMenuOpen = false;
//         _bottomNavIndex = 0;
//       });
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         backgroundColor: const Color(0xFFF7F7F7),
//         elevation: 0,
//         toolbarHeight: 120,
//         flexibleSpace: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//               vertical: 8.0,
//             ),
//             child: Column(
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     InkWell(
//                       onTap: _showVerifyBusinessSheet,
//                       borderRadius: BorderRadius.circular(30),
//                       child: Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 4,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(30),
//                           border: Border.all(color: Colors.grey.shade300),
//                         ),
//                         child: Row(
//                           children: [
//                             Stack(
//                               alignment: Alignment.bottomRight,
//                               children: [
//                                 const CircleAvatar(
//                                   radius: 16,
//                                   backgroundColor: Color(0xFF4CAF50),
//                                   child: Text(
//                                     '7',
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                   ),
//                                 ),
//                                 Container(
//                                   padding: const EdgeInsets.all(1),
//                                   decoration: const BoxDecoration(
//                                     color: Colors.white,
//                                     shape: BoxShape.circle,
//                                   ),
//                                   child: const Icon(
//                                     Icons.check_circle,
//                                     color: Color(0xFF4CAF50),
//                                     size: 10,
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(width: 8),
//                             const Text(
//                               'Verify Your Business',
//                               style: TextStyle(
//                                 color: Colors.black,
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             const Icon(
//                               Icons.keyboard_arrow_right,
//                               color: Colors.grey,
//                               size: 20,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 12,
//                         vertical: 8,
//                       ),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade200,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Row(
//                         children: [
//                           Icon(
//                             Icons.notifications,
//                             color: Colors.grey.shade800,
//                             size: 20,
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             'Need help?',
//                             style: TextStyle(
//                               color: Colors.grey.shade800,
//                               fontSize: 13,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(
//                         Icons.shield,
//                         color: Colors.green.shade700,
//                         size: 28,
//                       ),
//                       const SizedBox(width: 10),
//                       const Expanded(
//                         child: Text(
//                           'Subscribe & Enjoy!\nAd Free, Multi Device & much more...',
//                           style: TextStyle(color: Colors.black, fontSize: 13),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottom: PreferredSize(
//           preferredSize: const Size.fromHeight(48.0),
//           child: Container(
//             color: const Color(0xFFF7F7F7),
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Container(
//                     height: 40,
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius: BorderRadius.circular(25),
//                     ),
//                     child: TabBar(
//                       controller: _tabController,
//                       indicator: BoxDecoration(
//                         borderRadius: BorderRadius.circular(25),
//                         color: Colors.white,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.3),
//                             spreadRadius: 1,
//                             blurRadius: 3,
//                             offset: const Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       labelColor: Colors.black,
//                       unselectedLabelColor: Colors.grey.shade800,
//                       tabs: const [
//                         Tab(text: 'Customer'),
//                         Tab(text: 'Supplier'),
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Icon(Icons.filter_list, color: Colors.grey.shade700),
//                 const SizedBox(width: 16),
//                 Icon(Icons.search, color: Colors.grey.shade700),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [_buildCustomerTabView(), _buildSupplierTabView()],
//       ),
//       floatingActionButton: (_tabController.index == 0 && _customers.isNotEmpty)
//           ? _buildAddCustomerFAB()
//           : (_tabController.index == 1)
//           ? _buildAddSupplierFAB()
//           : null,
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//       bottomNavigationBar: _buildBottomNavBar(),
//     );
//   }

//   // --- Reusable Net Balance Card Widget ---
//   Widget _buildNetBalanceCard({
//     required int accountCount,
//     required double balanceValue,
//     required String balanceLabel,
//     required Color balanceColor,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 0),
//       child: Card(
//         elevation: 1,
//         color: Colors.white,
//         shadowColor: Colors.grey.withOpacity(0.2),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         child: InkWell(
//           onTap: () {},
//           borderRadius: BorderRadius.circular(10),
//           child: Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Net Balance',
//                         style: TextStyle(
//                           fontSize: 16,
//                           color: Colors.grey.shade700,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         '$accountCount Accounts',
//                         style: const TextStyle(
//                           fontSize: 13,
//                           color: Colors.black54,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//                     Text(
//                       '₹${balanceValue.abs().toStringAsFixed(0)}',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                         color: balanceColor,
//                       ),
//                     ),
//                     Text(
//                       balanceLabel,
//                       style: TextStyle(
//                         color: Colors.grey.shade600,
//                         fontSize: 12,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildCustomerTabView() {
//     if (_customers.isEmpty) {
//       return EmptyStateView(
//         isCustomer: true,
//         title: 'Start your digital ledger by adding a customer',
//         buttonText: 'Add Customer',
//         onAdd: () => _showAddContactDialog(isCustomer: true),
//       );
//     }
//     return Column(
//       children: [
//         _buildNetBalanceCard(
//           accountCount: _customers.length,
//           balanceValue: _customerNetBalance,
//           balanceLabel: _customerNetBalanceText,
//           balanceColor: _customerNetBalance >= 0
//               ? Colors.green.shade700
//               : Colors.red.shade700,
//         ),
//         Expanded(
//           child: ListView.builder(
//             padding: const EdgeInsets.only(top: 8, bottom: 80),
//             itemCount: _customers.length,
//             itemBuilder: (context, index) =>
//                 _buildContactListItem(_customers[index]),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildSupplierTabView() {
//     return Column(
//       children: [
//         _buildNetBalanceCard(
//           accountCount: _suppliers.length,
//           balanceValue: _supplierNetBalance,
//           balanceLabel: _supplierNetBalanceText,
//           balanceColor: _supplierNetBalance >= 0
//               ? Colors.red.shade700
//               : Colors.green.shade700,
//         ),
//         _suppliers.isEmpty
//             ? Expanded(
//                 child: EmptyStateView(
//                   isCustomer: false,
//                   title: 'Add your suppliers to manage payments easily',
//                   buttonText: 'Add Supplier',
//                   onAdd: () => _showAddContactDialog(isCustomer: false),
//                 ),
//               )
//             : Expanded(
//                 child: ListView.builder(
//                   padding: const EdgeInsets.only(top: 8, bottom: 80),
//                   itemCount: _suppliers.length,
//                   itemBuilder: (context, index) =>
//                       _buildContactListItem(_suppliers[index]),
//                 ),
//               ),
//       ],
//     );
//   }

//   Widget _buildContactListItem(Contact contact) {
//     final balance = contact.balance;
//     final balanceColor = balance >= 0
//         ? Colors.red.shade700
//         : Colors.green.shade700;

//     return Container(
//       color: Colors.white,
//       child: Column(
//         children: [
//           ListTile(
//             leading: CircleAvatar(
//               backgroundColor: const Color(0xFF00796B),
//               child: Text(
//                 contact.name[0].toUpperCase(),
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//             title: Text(
//               contact.name,
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             subtitle: Row(
//               children: [
//                 Icon(Icons.check, color: Colors.green.shade600, size: 14),
//                 const SizedBox(width: 4),
//                 Expanded(
//                   child: Text(
//                     contact.getLatestTransactionSummary(),
//                     style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ],
//             ),
//             trailing: Column(
//               crossAxisAlignment: CrossAxisAlignment.end,
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text(
//                   '₹${balance.abs().toStringAsFixed(0)}',
//                   style: TextStyle(
//                     color: balanceColor,
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                   ),
//                 ),
//                 Text(
//                   balance >= 0 ? 'Due' : 'Advance',
//                   style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
//                 ),
//               ],
//             ),
//             onTap: () async {
//               final result = await Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => CustomerDetailScreen(contact: contact),
//                 ),
//               );
//               if (result == 'DELETE_CONTACT') {
//                 setState(() {
//                   _customers.removeWhere((c) => c.id == contact.id);
//                   _suppliers.removeWhere((c) => c.id == contact.id);
//                 });
//               } else {
//                 setState(() {});
//               }
//             },
//           ),
//           const Divider(indent: 72, height: 1),
//         ],
//       ),
//     );
//   }

//   Widget _buildAddCustomerFAB() => FloatingActionButton.extended(
//     onPressed: () => _showAddContactDialog(isCustomer: true),
//     label: const Text(
//       'Add Customer',
//       style: TextStyle(color: Colors.white, fontSize: 16),
//     ),
//     icon: const Icon(Icons.add, color: Colors.white),
//     backgroundColor: const Color(0xFF0A7B3E),
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//   );

//   Widget _buildAddSupplierFAB() => FloatingActionButton.extended(
//     onPressed: () => _showAddContactDialog(isCustomer: false),
//     label: const Text(
//       'Add Supplier',
//       style: TextStyle(color: Colors.white, fontSize: 16),
//     ),
//     icon: const Icon(Icons.add, color: Colors.white),
//     backgroundColor: Colors.blue.shade700,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//   );

//   void _showAddContactDialog({required bool isCustomer}) {
//     final nameController = TextEditingController();
//     final phoneController = TextEditingController();
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Add New ${isCustomer ? 'Customer' : 'Supplier'}'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: 'Name'),
//             ),
//             TextField(
//               controller: phoneController,
//               decoration: const InputDecoration(labelText: 'Phone (Optional)'),
//               keyboardType: TextInputType.phone,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               if (nameController.text.isNotEmpty) {
//                 _addContact(
//                   nameController.text,
//                   phoneController.text,
//                   isCustomer,
//                 );
//                 Navigator.pop(context);
//               }
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildBottomNavBar() {
//     final isMoreSelected = _bottomNavIndex == 2;
//     return BottomNavigationBar(
//       currentIndex: _bottomNavIndex,
//       onTap: (index) {
//         if (index == 1) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => const MyPlansScreen()),
//           );
//         } else if (index == 2) {
//           if (_isMoreMenuOpen) {
//             Navigator.pop(context);
//           } else {
//             _showMoreMenu();
//           }
//         } else {
//           setState(() => _bottomNavIndex = index);
//         }
//       },
//       selectedItemColor: const Color(0xFF0A7B3E),
//       unselectedItemColor: Colors.grey.shade600,
//       type: BottomNavigationBarType.fixed,
//       items: [
//         const BottomNavigationBarItem(
//           icon: Icon(Icons.book_outlined),
//           label: 'Ledger',
//         ),
//         const BottomNavigationBarItem(
//           icon: Icon(Icons.settings_outlined),
//           label: 'My Plan',
//         ),
//         BottomNavigationBarItem(
//           icon: isMoreSelected
//               ? Container(
//                   padding: const EdgeInsets.all(4),
//                   decoration: const BoxDecoration(
//                     color: Color(0xFF0A7B3E),
//                     shape: BoxShape.circle,
//                   ),
//                   child: const Icon(Icons.close, color: Colors.white, size: 20),
//                 )
//               : const Icon(Icons.more_horiz),
//           label: 'More',
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import '../../models/contact.dart';
import '../../models/transaction.dart';
import '../../widgets/empty_state_view.dart';
import '../../widgets/sheets/more_options_sheet.dart';
import '../../widgets/sheets/verify_business_sheet.dart';
import '../plans/my_plans_screen.dart';
import 'customer_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _bottomNavIndex = 0;
  bool _isMoreMenuOpen = false;

  // Initializing with empty lists for a clean start
  final List<Contact> _customers = [];
  final List<Contact> _suppliers = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.removeListener(() {});
    _tabController.dispose();
    super.dispose();
  }

  // --- Customer Balance Logic ---
  double get _customerNetBalance =>
      _customers.fold(0.0, (sum, contact) => sum + contact.balance);

  String get _customerNetBalanceText {
    final balance = _customerNetBalance;
    if (balance > 0) return 'You Pay'; // Customer has to pay you
    if (balance < 0) return 'You Get'; // You have to get from customer
    return 'Net Balance';
  }

  // --- Supplier Balance Logic ---
  double get _supplierNetBalance =>
      _suppliers.fold(0.0, (sum, contact) => sum + contact.balance);

  String get _supplierNetBalanceText {
    final balance = _supplierNetBalance;
    // Note: The logic is reversed for suppliers
    if (balance > 0) return 'You will give'; // You have to give them money
    if (balance < 0) return 'You will get'; // You have an advance with them
    return 'Net Balance';
  }

  void _addContact(String name, String phone, bool isCustomer) {
    final newContact = Contact(
      id: UniqueKey().toString(),
      name: name,
      phone: phone,
      transactions: [],
    );
    setState(() {
      if (isCustomer) {
        _customers.insert(0, newContact);
      } else {
        _suppliers.insert(0, newContact);
      }
    });
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => CustomerDetailScreen(contact: newContact),
      ),
    );
  }

  void _showVerifyBusinessSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const VerifyBusinessSheet(),
    );
  }

  void _showMoreMenu() {
    setState(() {
      _isMoreMenuOpen = true;
      _bottomNavIndex = 2;
    });
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const MoreOptionsSheet(),
    ).whenComplete(() {
      setState(() {
        _isMoreMenuOpen = false;
        _bottomNavIndex = 0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFF7F7F7),
        elevation: 0,
        toolbarHeight: 120,
        flexibleSpace: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: _showVerifyBusinessSheet,
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                const CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Color(0xFF4CAF50),
                                  child: Text(
                                    '7',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(1),
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check_circle,
                                    color: Color(0xFF4CAF50),
                                    size: 10,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Verify Your Business',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_right,
                              color: Colors.grey,
                              size: 20,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.notifications,
                            color: Colors.grey.shade800,
                            size: 20,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Need help?',
                            style: TextStyle(
                              color: Colors.grey.shade800,
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.shield,
                        color: Colors.green.shade700,
                        size: 28,
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Subscribe & Enjoy!\nAd Free, Multi Device & much more...',
                          style: TextStyle(color: Colors.black, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48.0),
          child: Container(
            color: const Color(0xFFF7F7F7),
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 1,
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      labelColor: Colors.black,
                      unselectedLabelColor: Colors.grey.shade800,
                      tabs: const [
                        Tab(text: 'Customer'),
                        Tab(text: 'Supplier'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Icon(Icons.filter_list, color: Colors.grey.shade700),
                const SizedBox(width: 16),
                Icon(Icons.search, color: Colors.grey.shade700),
              ],
            ),
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_buildCustomerTabView(), _buildSupplierTabView()],
      ),
      floatingActionButton: (_tabController.index == 0 && _customers.isNotEmpty)
          ? _buildAddCustomerFAB()
          : (_tabController.index == 1 && _suppliers.isNotEmpty)
          ? _buildAddSupplierFAB()
          : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // --- Reusable Net Balance Card Widget ---
  Widget _buildNetBalanceCard({
    required int accountCount,
    required double balanceValue,
    required String balanceLabel,
    required Color balanceColor,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 0),
      child: Card(
        elevation: 1,
        color: Colors.white,
        shadowColor: Colors.grey.withOpacity(0.2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(10),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Net Balance',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey.shade700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '$accountCount Accounts',
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${balanceValue.abs().toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: balanceColor,
                      ),
                    ),
                    Text(
                      balanceLabel,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Icon(Icons.keyboard_arrow_right, color: Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerTabView() {
    if (_customers.isEmpty) {
      return EmptyStateView(
        isCustomer: true,
        title: 'Start your digital ledger by adding a customer',
        buttonText: 'Add Customer',
        onAdd: () => _showAddContactDialog(isCustomer: true),
      );
    }
    return Column(
      children: [
        _buildNetBalanceCard(
          accountCount: _customers.length,
          balanceValue: _customerNetBalance,
          balanceLabel: _customerNetBalanceText,
          balanceColor: _customerNetBalance >= 0
              ? Colors.green.shade700
              : Colors.red.shade700,
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 80),
            itemCount: _customers.length,
            itemBuilder: (context, index) =>
                _buildContactListItem(_customers[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildSupplierTabView() {
    if (_suppliers.isEmpty) {
      return EmptyStateView(
        isCustomer: false,
        title: 'Add your suppliers to manage payments easily',
        buttonText: 'Add Supplier',
        onAdd: () => _showAddContactDialog(isCustomer: false),
      );
    }
    return Column(
      children: [
        _buildNetBalanceCard(
          accountCount: _suppliers.length,
          balanceValue: _supplierNetBalance,
          balanceLabel: _supplierNetBalanceText,
          balanceColor: _supplierNetBalance >= 0
              ? Colors.red.shade700
              : Colors.green.shade700,
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 8, bottom: 80),
            itemCount: _suppliers.length,
            itemBuilder: (context, index) =>
                _buildContactListItem(_suppliers[index]),
          ),
        ),
      ],
    );
  }

  Widget _buildContactListItem(Contact contact) {
    final balance = contact.balance;
    final balanceColor = balance >= 0
        ? Colors.red.shade700
        : Colors.green.shade700;

    return Container(
      color: Colors.white,
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF00796B),
              child: Text(
                contact.name[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            title: Text(
              contact.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Row(
              children: [
                Icon(Icons.check, color: Colors.green.shade600, size: 14),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    contact.getLatestTransactionSummary(),
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '₹${balance.abs().toStringAsFixed(0)}',
                  style: TextStyle(
                    color: balanceColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  balance >= 0 ? 'Due' : 'Advance',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CustomerDetailScreen(contact: contact),
                ),
              );
              if (result == 'DELETE_CONTACT') {
                setState(() {
                  _customers.removeWhere((c) => c.id == contact.id);
                  _suppliers.removeWhere((c) => c.id == contact.id);
                });
              } else {
                setState(() {});
              }
            },
          ),
          const Divider(indent: 72, height: 1),
        ],
      ),
    );
  }

  Widget _buildAddCustomerFAB() => FloatingActionButton.extended(
    onPressed: () => _showAddContactDialog(isCustomer: true),
    label: const Text(
      'Add Customer',
      style: TextStyle(color: Colors.white, fontSize: 16),
    ),
    icon: const Icon(Icons.add, color: Colors.white),
    backgroundColor: const Color(0xFF0A7B3E),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  );

  Widget _buildAddSupplierFAB() => FloatingActionButton.extended(
    onPressed: () => _showAddContactDialog(isCustomer: false),
    label: const Text(
      'Add Supplier',
      style: TextStyle(color: Colors.white, fontSize: 16),
    ),
    icon: const Icon(Icons.add, color: Colors.white),
    backgroundColor: Colors.blue.shade700,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
  );

  void _showAddContactDialog({required bool isCustomer}) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add New ${isCustomer ? 'Customer' : 'Supplier'}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(labelText: 'Phone (Optional)'),
              keyboardType: TextInputType.phone,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty) {
                _addContact(
                  nameController.text,
                  phoneController.text,
                  isCustomer,
                );
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final isMoreSelected = _bottomNavIndex == 2;
    return BottomNavigationBar(
      currentIndex: _bottomNavIndex,
      onTap: (index) {
        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const MyPlansScreen()),
          );
        } else if (index == 2) {
          if (_isMoreMenuOpen) {
            Navigator.pop(context);
          } else {
            _showMoreMenu();
          }
        } else {
          setState(() => _bottomNavIndex = index);
        }
      },
      selectedItemColor: const Color(0xFF0A7B3E),
      unselectedItemColor: Colors.grey.shade600,
      type: BottomNavigationBarType.fixed,
      items: [
        const BottomNavigationBarItem(
          icon: Icon(Icons.book_outlined),
          label: 'Ledger',
        ),
        const BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          label: 'My Plan',
        ),
        BottomNavigationBarItem(
          icon: isMoreSelected
              ? Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Color(0xFF0A7B3E),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, color: Colors.white, size: 20),
                )
              : const Icon(Icons.more_horiz),
          label: 'More',
        ),
      ],
    );
  }
}
