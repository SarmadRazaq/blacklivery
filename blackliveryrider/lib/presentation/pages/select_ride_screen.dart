import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/mock_data.dart';
import '../../core/data/booking_state.dart';
import '../widgets/custom_button.dart';
import 'confirm_pickup_screen.dart';

class SelectRideScreen extends StatefulWidget {
  const SelectRideScreen({super.key});

  @override
  State<SelectRideScreen> createState() => _SelectRideScreenState();
}

class _SelectRideScreenState extends State<SelectRideScreen> {
  final BookingState _bookingState = BookingState();
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final rideOptions = _bookingState.rideOptions;
    final distance = _bookingState.estimatedDistance;

    return Scaffold(
      backgroundColor: AppColors.bgPri,
      body: Column(
        children: [
          // Map area with route
          Expanded(
            flex: 3,
            child: Stack(
              children: [
                // Map placeholder
                Container(
                  width: double.infinity,
                  color: AppColors.bgSec,
                  child: CustomPaint(
                    painter: _RoutePainter(),
                    child: const SizedBox.expand(),
                  ),
                ),
                
                // Back button
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.bgPri,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.inputBorder),
                        ),
                        child: const Icon(
                          Icons.chevron_left,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Edit route button
                Positioned(
                  top: 60,
                  right: 16,
                  child: SafeArea(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.bgPri,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Text(
                        'Edit route',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom section with ride options
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.bgPri,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Choose a ride',
                  style: AppTextStyles.heading3,
                ),
                
                const SizedBox(height: 16),
                
                // Ride options list
                SizedBox(
                  height: 140,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: rideOptions.length,
                    itemBuilder: (context, index) {
                      final option = rideOptions[index];
                      final price = option.calculatePrice(distance);
                      final isSelected = _selectedIndex == index;
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() => _selectedIndex = index);
                          _bookingState.selectRideOption(option);
                        },
                        child: _buildRideCard(
                          option: option,
                          price: price,
                          isSelected: isSelected,
                        ),
                      );
                    },
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Book button
                CustomButton.main(
                  text: 'Ride ${rideOptions[_selectedIndex].name}',
                  onTap: () {
                    _bookingState.selectRideOption(rideOptions[_selectedIndex]);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ConfirmPickupScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRideCard({
    required RideOption option,
    required double price,
    required bool isSelected,
  }) {
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.yellow90.withOpacity(0.1) : AppColors.inputBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? AppColors.yellow90 : AppColors.inputBorder,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Price
          Text(
            '\$${price.toStringAsFixed(0)}',
            style: AppTextStyles.heading3.copyWith(
              color: isSelected ? AppColors.yellow90 : Colors.white,
            ),
          ),
          
          const SizedBox(height: 4),
          
          // Car type
          Text(
            option.name,
            style: AppTextStyles.caption.copyWith(
              color: AppColors.txtInactive,
            ),
          ),
          
          // Rating
          Row(
            children: [
              const Icon(Icons.star, color: AppColors.yellow90, size: 12),
              const SizedBox(width: 4),
              Text(
                '4.9',
                style: AppTextStyles.caption.copyWith(
                  color: AppColors.txtInactive,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          
          const Spacer(),
          
          // Car image placeholder
          Center(
            child: Icon(
              Icons.directions_car,
              color: isSelected ? AppColors.yellow90 : Colors.white54,
              size: 40,
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for route line
class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.yellow90
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width * 0.2, size.height * 0.3);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.5,
      size.width * 0.8,
      size.height * 0.7,
    );
    
    canvas.drawPath(path, paint);
    
    // Draw dots
    final dotPaint = Paint()
      ..color = AppColors.yellow90
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.3), 8, dotPaint);
    
    dotPaint.color = Colors.red;
    canvas.drawCircle(Offset(size.width * 0.8, size.height * 0.7), 8, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
