import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/booking_state.dart';
import '../widgets/custom_button.dart';
import 'arriving_destination_screen.dart';
import 'ride_completed_screen.dart';

class RideInProgressScreen extends StatefulWidget {
  const RideInProgressScreen({super.key});

  @override
  State<RideInProgressScreen> createState() => _RideInProgressScreenState();
}

class _RideInProgressScreenState extends State<RideInProgressScreen> {
  final BookingState _bookingState = BookingState();
  int _minutesRemaining = 15;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTrip();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTrip() {
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_minutesRemaining > 1) {
        setState(() => _minutesRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  void _shareRide() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Share link copied!')),
    );
  }

  void _emergencyCall() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.bgSec,
        title: Text('Emergency', style: AppTextStyles.heading3),
        content: Text(
          'Do you want to call emergency services?',
          style: AppTextStyles.body.copyWith(color: AppColors.txtInactive),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel', style: AppTextStyles.body),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Calling emergency services...')),
              );
            },
            child: Text(
              'Call 911',
              style: AppTextStyles.body.copyWith(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void _completeRide() {
    _bookingState.updateBookingStatus('completed');
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const RideCompletedScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final driver = _bookingState.assignedDriver;
    final booking = _bookingState.currentBooking;

    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: SafeArea(
        child: Column(
          children: [
            // Map placeholder (simulating route)
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                color: AppColors.bgSec,
                child: Stack(
                  children: [
                    const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.directions_car,
                            color: AppColors.yellow90,
                            size: 50,
                          ),
                          SizedBox(height: 16),
                          Text(
                            'Ride in Progress',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Share button
                    Positioned(
                      top: 16,
                      right: 16,
                      child: GestureDetector(
                        onTap: _shareRide,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppColors.bgPri,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.inputBorder),
                          ),
                          child: const Icon(
                            Icons.share,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    // Emergency button
                    Positioned(
                      top: 16,
                      left: 16,
                      child: GestureDetector(
                        onTap: _emergencyCall,
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.2),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.red.withOpacity(0.5)),
                          ),
                          child: const Icon(
                            Icons.emergency,
                            color: Colors.red,
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Trip info
            Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // ETA bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.access_time, color: AppColors.yellow90, size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Estimated arrival',
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.txtInactive,
                                ),
                              ),
                              Text(
                                '$_minutesRemaining min remaining',
                                style: AppTextStyles.body.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          '${booking?.distanceKm.toStringAsFixed(1) ?? '0'} mi',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.yellow90,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Route summary
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Column(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: AppColors.yellow90,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            Container(
                              width: 2,
                              height: 24,
                              color: AppColors.inputBorder,
                            ),
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _bookingState.pickupLocation?.name ?? 'Pickup',
                                style: AppTextStyles.body.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                _bookingState.dropoffLocation?.name ?? 'Dropoff',
                                style: AppTextStyles.body.copyWith(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Driver info
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.inputBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.yellow90, width: 2),
                          ),
                          child: const Icon(Icons.person, color: Colors.white),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                driver?.name ?? 'Driver',
                                style: AppTextStyles.body.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${driver?.carModel ?? ''} • ${driver?.licensePlate ?? ''}',
                                style: AppTextStyles.caption.copyWith(
                                  color: AppColors.txtInactive,
                                ),
                              ),
                            ],
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Calling driver...')),
                            );
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.bgPri,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.phone, color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Complete ride button (for demo)
                  CustomButton.main(
                    text: 'Complete Ride (Demo)',
                    onTap: _completeRide,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
