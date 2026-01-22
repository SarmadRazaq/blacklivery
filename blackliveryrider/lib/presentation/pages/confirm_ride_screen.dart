import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/booking_state.dart';
import '../widgets/custom_button.dart';
import 'searching_driver_screen.dart';

class ConfirmRideScreen extends StatefulWidget {
  const ConfirmRideScreen({super.key});

  @override
  State<ConfirmRideScreen> createState() => _ConfirmRideScreenState();
}

class _ConfirmRideScreenState extends State<ConfirmRideScreen> {
  final BookingState _bookingState = BookingState();
  bool _isLoading = false;

  Future<void> _confirmRide() async {
    setState(() => _isLoading = true);

    try {
      await _bookingState.confirmBooking();
      
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const SearchingDriverScreen(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final rideOption = _bookingState.selectedRideOption;
    final distance = _bookingState.estimatedDistance;
    final price = rideOption?.calculatePrice(distance) ?? 0;

    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
                  ),
                  const Spacer(),
                  Text('Confirm Ride', style: AppTextStyles.heading3),
                  const Spacer(),
                  const SizedBox(width: 28),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Map placeholder
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: AppColors.bgSec,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.map,
                          color: AppColors.txtInactive,
                          size: 60,
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Route details
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.inputBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Column(
                        children: [
                          _buildRouteRow(
                            icon: Icons.circle,
                            iconColor: AppColors.yellow90,
                            iconSize: 12,
                            title: 'Pickup',
                            subtitle: _bookingState.pickupLocation?.name ?? '',
                            time: _bookingState.formattedScheduledTime,
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 5),
                            child: SizedBox(
                              height: 30,
                              child: VerticalDivider(
                                color: AppColors.inputBorder,
                                thickness: 2,
                              ),
                            ),
                          ),
                          _buildRouteRow(
                            icon: Icons.circle,
                            iconColor: Colors.red,
                            iconSize: 12,
                            title: 'Dropoff',
                            subtitle: _bookingState.dropoffLocation?.name ?? '',
                            time: '',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Ride details
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.inputBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 35,
                                decoration: BoxDecoration(
                                  color: AppColors.bgPri,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.directions_car,
                                  color: AppColors.yellow90,
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rideOption?.name ?? 'Ride',
                                      style: AppTextStyles.body.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '${rideOption?.estimatedMinutes ?? 0} min • ${distance.toStringAsFixed(1)} mi',
                                      style: AppTextStyles.caption.copyWith(
                                        color: AppColors.txtInactive,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Text(
                                '\$${price.toStringAsFixed(2)}',
                                style: AppTextStyles.heading3.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Divider(color: AppColors.inputBorder),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Payment',
                                style: AppTextStyles.body.copyWith(
                                  color: AppColors.txtInactive,
                                ),
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.credit_card,
                                    color: AppColors.yellow90,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '**** 4242',
                                    style: AppTextStyles.body.copyWith(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (_bookingState.isForSomeoneElse) ...[
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Booking For',
                                  style: AppTextStyles.body.copyWith(
                                    color: AppColors.txtInactive,
                                  ),
                                ),
                                Text(
                                  _bookingState.recipientName ?? 'Someone Else',
                                  style: AppTextStyles.body.copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Confirm Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: CustomButton.main(
                text: _isLoading ? 'Processing...' : 'Confirm & Book',
                onTap: _isLoading ? null : _confirmRide,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteRow({
    required IconData icon,
    required Color iconColor,
    required double iconSize,
    required String title,
    required String subtitle,
    required String time,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: iconSize),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.txtInactive,
                ),
              ),
              Text(
                subtitle,
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontSize: 14,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        if (time.isNotEmpty)
          Text(
            time,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.yellow90,
            ),
          ),
      ],
    );
  }
}
