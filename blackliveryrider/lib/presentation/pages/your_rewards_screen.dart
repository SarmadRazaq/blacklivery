import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class ReferralReward {
  final String name;
  final DateTime date;
  final String amount;

  ReferralReward({
    required this.name,
    required this.date,
    required this.amount,
  });
}

class YourRewardsScreen extends StatelessWidget {
  const YourRewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ReferralReward> rewards = [
      ReferralReward(
        name: 'John Doe',
        date: DateTime(2024, 10, 8),
        amount: '₦500',
      ),
      ReferralReward(
        name: 'John Doe',
        date: DateTime(2024, 10, 8),
        amount: '₦500',
      ),
      ReferralReward(
        name: 'John Doe',
        date: DateTime(2024, 10, 8),
        amount: '₦500',
      ),
      ReferralReward(
        name: 'John Doe',
        date: DateTime(2024, 10, 8),
        amount: '₦500',
      ),
    ];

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
          'Your rewards',
          style: AppTextStyles.heading3.copyWith(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Total Credits Earned Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 32),
              decoration: BoxDecoration(
                color: AppColors.inputBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.inputBorder),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 8,
                        height: 1,
                        color: AppColors.txtInactive,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Total credits earned',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.txtInactive,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        width: 8,
                        height: 1,
                        color: AppColors.txtInactive,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$4,250',
                    style: AppTextStyles.heading1.copyWith(
                      fontSize: 48,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'For every successful referral, you receive ₦500\ncredits toward your next ride.',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.txtInactive,
                      fontSize: 11,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Referral History Header
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 1,
                  color: AppColors.inputBorder,
                ),
                const SizedBox(width: 12),
                Text(
                  'Referral History',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.txtInactive,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 40,
                  height: 1,
                  color: AppColors.inputBorder,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Referral History List
            Expanded(
              child: ListView.separated(
                itemCount: rewards.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final reward = rewards[index];
                  return Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.inputBorder),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                reward.name,
                                style: AppTextStyles.body.copyWith(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'You earned on Oct ${reward.date.day}, ${reward.date.year}',
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.yellow90,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          reward.amount,
                          style: AppTextStyles.body.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Redeem Credits Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Credits redeemed to wallet!'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.yellow90,
                  foregroundColor: AppColors.bgPri,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  'Redeem credits to wallet',
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.bgPri,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
