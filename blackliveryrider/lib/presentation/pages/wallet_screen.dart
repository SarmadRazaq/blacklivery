import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home_screen.dart';
import 'add_funds_screen.dart';
import 'manage_payment_methods_screen.dart';
import 'loyalty_rewards_screen.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  int _selectedNavIndex = 3; // Wallet tab

  // Mock transaction data
  final List<WalletTransaction> _transactions = [
    WalletTransaction(
      id: 't1',
      description: 'Johson\'s Expedites 08953 SFO arc...',
      date: DateTime.now().subtract(const Duration(days: 1)),
      amount: 200,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't2',
      description: 'Expedites 09a Ogbunpokora Ok...',
      date: DateTime.now().subtract(const Duration(days: 2)),
      amount: 5000,
      type: 'credit',
    ),
    WalletTransaction(
      id: 't3',
      description: 'Booth Collections 043352 456...',
      date: DateTime.now().subtract(const Duration(days: 3)),
      amount: 800,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't4',
      description: 'Oloma\'s OASESA 890...',
      date: DateTime.now().subtract(const Duration(days: 5)),
      amount: 190,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't5',
      description: 'Cassandra on the Chicago#0093 r...',
      date: DateTime.now().subtract(const Duration(days: 7)),
      amount: 600,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't6',
      description: 'Pop D Chicag HOUSE SHI, the...',
      date: DateTime.now().subtract(const Duration(days: 10)),
      amount: 800,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't7',
      description: 'Omotola the Chicago#0093 acc N...',
      date: DateTime.now().subtract(const Duration(days: 12)),
      amount: 850,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't8',
      description: 'Usted the Debues 3#019 645...',
      date: DateTime.now().subtract(const Duration(days: 14)),
      amount: 190,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't9',
      description: 'ITANSNEWS #70TER 247...',
      date: DateTime.now().subtract(const Duration(days: 16)),
      amount: 300,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't10',
      description: 'Mytrack Contessa FAKE 890...',
      date: DateTime.now().subtract(const Duration(days: 18)),
      amount: 990,
      type: 'debit',
    ),
    WalletTransaction(
      id: 't11',
      description: 'Aset Collection 00231933 the...',
      date: DateTime.now().subtract(const Duration(days: 20)),
      amount: 690,
      type: 'debit',
    ),
  ];

  void _onNavTap(int index) {
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } else {
      setState(() => _selectedNavIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'My Wallet',
                style: AppTextStyles.heading2.copyWith(fontSize: 24),
              ),
            ),

            // Balance Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.inputBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current balance',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.txtInactive,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '\$4,250',
                      style: AppTextStyles.heading1.copyWith(
                        fontSize: 36,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const AddFundsScreen(),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(
                                color: AppColors.yellow90,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Center(
                                child: Text(
                                  '+ withdraw',
                                  style: AppTextStyles.body.copyWith(
                                    color: Colors.black,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.bgPri,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.inputBorder),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.headset_mic_outlined,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Support',
                                style: AppTextStyles.body.copyWith(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Manage Payment Methods
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildMenuOption(
                title: 'Manage Payment Methods',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ManagePaymentMethodsScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Loyalty & Rewards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: _buildMenuOption(
                title: 'Loyalty & Rewards',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoyaltyRewardsScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Transaction History Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Transaction History',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Row(
                    children: [
                      _buildFilterChip(Icons.list, isSelected: true),
                      const SizedBox(width: 8),
                      _buildFilterChip(Icons.filter_list),
                      const SizedBox(width: 8),
                      _buildFilterChip(Icons.calendar_today),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Transaction List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _transactions.length,
                itemBuilder: (context, index) {
                  return _buildTransactionItem(_transactions[index]);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        selectedIndex: _selectedNavIndex,
        onTap: _onNavTap,
      ),
    );
  }

  Widget _buildMenuOption({
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: AppTextStyles.body.copyWith(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.txtInactive,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(IconData icon, {bool isSelected = false}) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.yellow90.withOpacity(0.2) : AppColors.inputBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSelected ? AppColors.yellow90 : AppColors.inputBorder,
        ),
      ),
      child: Icon(
        icon,
        color: isSelected ? AppColors.yellow90 : AppColors.txtInactive,
        size: 16,
      ),
    );
  }

  Widget _buildTransactionItem(WalletTransaction transaction) {
    final isCredit = transaction.type == 'credit';
    
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  _formatDate(transaction.date),
                  style: AppTextStyles.caption.copyWith(
                    color: isCredit ? AppColors.success : AppColors.txtInactive,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${isCredit ? '+' : ''}\$${transaction.amount.toStringAsFixed(0)}',
            style: AppTextStyles.body.copyWith(
              color: isCredit ? AppColors.success : Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day} - ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class WalletTransaction {
  final String id;
  final String description;
  final DateTime date;
  final double amount;
  final String type; // 'credit' or 'debit'

  WalletTransaction({
    required this.id,
    required this.description,
    required this.date,
    required this.amount,
    required this.type,
  });
}
