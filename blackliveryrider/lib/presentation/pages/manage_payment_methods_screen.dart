import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import 'add_payment_method_screen.dart';

class ManagePaymentMethodsScreen extends StatefulWidget {
  const ManagePaymentMethodsScreen({super.key});

  @override
  State<ManagePaymentMethodsScreen> createState() =>
      _ManagePaymentMethodsScreenState();
}

class _ManagePaymentMethodsScreenState
    extends State<ManagePaymentMethodsScreen> {
  final List<SavedPaymentMethod> _paymentMethods = [
    SavedPaymentMethod(
      id: 'mc1',
      type: 'mastercard',
      lastFour: '***0233',
      isDefault: false,
    ),
    SavedPaymentMethod(
      id: 'visa1',
      type: 'visa',
      lastFour: '***0233',
      isDefault: false,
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
          'Manage Payment Methods',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Payment methods list
            ..._paymentMethods
                .map((method) => _buildPaymentMethodCard(method)),

            const SizedBox(height: 16),

            // Add payment method button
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
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: AppColors.inputBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.inputBorder,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add,
                      color: AppColors.yellow90,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Add payment method',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.yellow90,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodCard(SavedPaymentMethod method) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        children: [
          // Card type indicator
          Container(
            width: 50,
            height: 35,
            decoration: BoxDecoration(
              color: AppColors.bgPri,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.inputBorder),
            ),
            child: Center(
              child: _buildCardTypeIcon(method.type),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${_getCardTypeName(method.type)} ${method.lastFour}',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Options menu
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert,
              color: AppColors.txtInactive,
              size: 20,
            ),
            color: AppColors.bgSec,
            onSelected: (value) {
              if (value == 'delete') {
                _deletePaymentMethod(method);
              } else if (value == 'default') {
                _setAsDefault(method);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'default',
                child: Text(
                  'Set as default',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 13,
                  ),
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text(
                  'Delete',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardTypeIcon(String type) {
    switch (type) {
      case 'mastercard':
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.8),
                shape: BoxShape.circle,
              ),
            ),
            Transform.translate(
              offset: const Offset(-6, 0),
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.8),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        );
      case 'visa':
        return Text(
          'VISA',
          style: AppTextStyles.caption.copyWith(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 10,
          ),
        );
      default:
        return Icon(
          Icons.credit_card,
          color: Colors.white,
          size: 20,
        );
    }
  }

  String _getCardTypeName(String type) {
    switch (type) {
      case 'mastercard':
        return 'Mastercard';
      case 'visa':
        return 'Visa';
      default:
        return 'Card';
    }
  }

  void _deletePaymentMethod(SavedPaymentMethod method) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.bgSec,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text('Delete Card?', style: AppTextStyles.heading3),
        content: Text(
          'Are you sure you want to remove this payment method?',
          style: AppTextStyles.body.copyWith(color: AppColors.txtInactive),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: AppTextStyles.body),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _paymentMethods.removeWhere((m) => m.id == method.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Card removed')),
              );
            },
            child: Text(
              'Delete',
              style: AppTextStyles.body.copyWith(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _setAsDefault(SavedPaymentMethod method) {
    setState(() {
      for (var m in _paymentMethods) {
        m.isDefault = m.id == method.id;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Default payment method updated')),
    );
  }
}

class SavedPaymentMethod {
  final String id;
  final String type;
  final String lastFour;
  bool isDefault;

  SavedPaymentMethod({
    required this.id,
    required this.type,
    required this.lastFour,
    this.isDefault = false,
  });
}
