import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'add_payment_method_screen.dart';

class AddFundsScreen extends StatefulWidget {
  const AddFundsScreen({super.key});

  @override
  State<AddFundsScreen> createState() => _AddFundsScreenState();
}

class _AddFundsScreenState extends State<AddFundsScreen> {
  int _selectedAmount = 50;
  String _customAmount = '';
  String _selectedPaymentMethod = 'mastercard';

  final List<int> _presetAmounts = [20, 50, 100];

  final List<PaymentMethodOption> _paymentMethods = [
    PaymentMethodOption(
      id: 'mastercard',
      name: 'Mastercard',
      lastFour: '***3233',
      type: 'mastercard',
    ),
    PaymentMethodOption(
      id: 'visa',
      name: 'Visa',
      lastFour: '***3233',
      type: 'visa',
    ),
    PaymentMethodOption(
      id: 'apple_pay',
      name: 'Apple Pay',
      lastFour: '',
      type: 'apple_pay',
    ),
    PaymentMethodOption(
      id: 'google_pay',
      name: 'Google Pay',
      lastFour: '',
      type: 'google_pay',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgPri,
      appBar: AppBar(
        backgroundColor: AppColors.bgPri,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.inputBg,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: const Icon(
              Icons.chevron_left,
              color: Colors.white,
            ),
          ),
        ),
        title: Text(
          'Add Funds',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount selection
            Text(
              'How much do you want to add?',
              style: AppTextStyles.body.copyWith(
                color: AppColors.txtInactive,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 12),

            // Preset amounts
            Row(
              children: _presetAmounts.map((amount) {
                final isSelected = _selectedAmount == amount && _customAmount.isEmpty;
                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedAmount = amount;
                        _customAmount = '';
                      });
                    },
                    child: Container(
                      margin: EdgeInsets.only(
                        right: amount != _presetAmounts.last ? 8 : 0,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.yellow90.withOpacity(0.2)
                            : AppColors.inputBg,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.yellow90
                              : AppColors.inputBorder,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '\$$amount',
                          style: AppTextStyles.body.copyWith(
                            color: isSelected ? AppColors.yellow90 : Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 12),

            // Custom amount input
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.inputBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.inputBorder),
              ),
              child: TextField(
                style: AppTextStyles.body.copyWith(color: Colors.white),
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: 'Enter a custom amount',
                  hintStyle: AppTextStyles.body.copyWith(
                    color: AppColors.txtInactive,
                    fontSize: 13,
                  ),
                  border: InputBorder.none,
                  prefixText: '\$ ',
                  prefixStyle: AppTextStyles.body.copyWith(
                    color: AppColors.yellow90,
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _customAmount = value;
                    if (value.isNotEmpty) {
                      _selectedAmount = int.tryParse(value) ?? 0;
                    }
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // Payment methods section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Select payment methods',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.txtInactive,
                    fontSize: 13,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.txtInactive,
                  size: 18,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Payment method options
            ..._paymentMethods.map((method) => _buildPaymentMethodOption(method)),

            // Add payment method
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AddPaymentMethodScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(
                  children: [
                    Text(
                      'Add payment method',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.yellow90,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.chevron_right,
                      color: AppColors.yellow90,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // Add funds button
            GestureDetector(
              onTap: () {
                final amount = _customAmount.isNotEmpty
                    ? int.tryParse(_customAmount) ?? _selectedAmount
                    : _selectedAmount;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Adding \$$amount to wallet...')),
                );
                Navigator.pop(context);
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.inputBorder),
                ),
                child: Center(
                  child: Text(
                    'Add funds',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodOption(PaymentMethodOption method) {
    final isSelected = _selectedPaymentMethod == method.id;

    return GestureDetector(
      onTap: () {
        setState(() => _selectedPaymentMethod = method.id);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.inputBorder, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            _buildPaymentIcon(method.type),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                method.lastFour.isNotEmpty
                    ? '${method.name} ${method.lastFour}'
                    : method.name,
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontSize: 13,
                ),
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.yellow90 : AppColors.inputBorder,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: const BoxDecoration(
                          color: AppColors.yellow90,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentIcon(String type) {
    IconData icon;
    Color color;

    switch (type) {
      case 'mastercard':
        icon = Icons.credit_card;
        color = Colors.orange;
        break;
      case 'visa':
        icon = Icons.credit_card;
        color = Colors.blue;
        break;
      case 'apple_pay':
        icon = Icons.apple;
        color = Colors.white;
        break;
      case 'google_pay':
        icon = Icons.g_mobiledata;
        color = Colors.white;
        break;
      default:
        icon = Icons.credit_card;
        color = Colors.white;
    }

    return Container(
      width: 32,
      height: 22,
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Icon(icon, color: color, size: 16),
    );
  }
}

class PaymentMethodOption {
  final String id;
  final String name;
  final String lastFour;
  final String type;

  PaymentMethodOption({
    required this.id,
    required this.name,
    required this.lastFour,
    required this.type,
  });
}
