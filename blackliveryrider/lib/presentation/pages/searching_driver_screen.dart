import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/booking_state.dart';
import 'driver_arriving_screen.dart';

class SearchingDriverScreen extends StatefulWidget {
  const SearchingDriverScreen({super.key});

  @override
  State<SearchingDriverScreen> createState() => _SearchingDriverScreenState();
}

class _SearchingDriverScreenState extends State<SearchingDriverScreen>
    with TickerProviderStateMixin {
  final BookingState _bookingState = BookingState();
  late AnimationController _pulseController;
  late AnimationController _rotationController;
  late Animation<double> _pulseAnimation;
  bool _isConnecting = false;

  @override
  void initState() {
    super.initState();
    
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    
    _rotationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();
    
    _pulseAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(_pulseController);
    
    _findDriver();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _findDriver() async {
    // Show searching for 2 seconds
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() {
        _isConnecting = true;
      });
    }
    
    // Then show connecting for another 1 second
    await Future.delayed(const Duration(seconds: 1));
    
    try {
      await _bookingState.findDriver();
      
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const DriverArrivingScreen(),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error finding driver: $e')),
        );
      }
    }
  }

  void _cancelSearch() {
    _bookingState.cancelBooking();
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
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
                    painter: _SearchMapPainter(
                      animation: _pulseAnimation,
                      isConnecting: _isConnecting,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                
                // Close button
                SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: GestureDetector(
                      onTap: _cancelSearch,
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.bgPri,
                          shape: BoxShape.circle,
                          border: Border.all(color: AppColors.inputBorder),
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Searching/Connecting text
                SafeArea(
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Pulsing circle animation
                        AnimatedBuilder(
                          animation: _pulseController,
                          builder: (context, child) {
                            return Stack(
                              alignment: Alignment.center,
                              children: [
                                // Outer pulsing circles
                                for (var i = 0; i < 3; i++)
                                  Transform.scale(
                                    scale: 1.0 + (_pulseAnimation.value + i * 0.3) % 1.0 * 0.6,
                                    child: Container(
                                      width: 80,
                                      height: 80,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.yellow90.withOpacity(
                                            (1 - ((_pulseAnimation.value + i * 0.3) % 1.0)) * 0.5,
                                          ),
                                          width: 2,
                                        ),
                                      ),
                                    ),
                                  ),
                                // Center circle
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.yellow90,
                                  ),
                                  child: const Icon(
                                    Icons.local_taxi,
                                    color: Colors.black,
                                    size: 30,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                        
                        const SizedBox(height: 20),
                        
                        Text(
                          _isConnecting ? 'Connecting...' : 'Searching...',
                          style: AppTextStyles.heading3.copyWith(
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Bottom section with locations
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: AppColors.bgPri,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Pickup location
                _buildLocationRow(
                  color: AppColors.yellow90,
                  title: _bookingState.pickupLocation?.name ?? 'Pickup Location',
                  subtitle: _bookingState.pickupLocation?.address ?? '',
                  trailing: _buildTimeChip('10:00 AM'),
                ),
                
                // Dotted line
                Padding(
                  padding: const EdgeInsets.only(left: 4.5),
                  child: Column(
                    children: List.generate(3, (index) => Container(
                      width: 1,
                      height: 6,
                      margin: const EdgeInsets.symmetric(vertical: 2),
                      color: AppColors.inputBorder,
                    )),
                  ),
                ),
                
                // Dropoff location
                _buildLocationRow(
                  color: Colors.red,
                  title: _bookingState.dropoffLocation?.name ?? 'Dropoff Location',
                  subtitle: _bookingState.dropoffLocation?.address ?? '',
                ),
                
                const SizedBox(height: 24),
                
                // Cancel button
                GestureDetector(
                  onTap: _cancelSearch,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.red.withOpacity(0.5)),
                    ),
                    child: Center(
                      child: Text(
                        'Cancel Ride',
                        style: AppTextStyles.body.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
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

  Widget _buildLocationRow({
    required Color color,
    required String title,
    required String subtitle,
    Widget? trailing,
  }) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  fontSize: 14,
                ),
              ),
              if (subtitle.isNotEmpty)
                Text(
                  subtitle,
                  style: AppTextStyles.caption.copyWith(
                    color: AppColors.txtInactive,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }

  Widget _buildTimeChip(String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Text(
        time,
        style: AppTextStyles.caption.copyWith(
          color: Colors.white,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _SearchMapPainter extends CustomPainter {
  final Animation<double> animation;
  final bool isConnecting;

  _SearchMapPainter({
    required this.animation,
    required this.isConnecting,
  }) : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    // Draw grid lines to simulate map
    final linePaint = Paint()
      ..color = Colors.white10
      ..strokeWidth = 1;

    for (var i = 0; i < 10; i++) {
      canvas.drawLine(
        Offset(0, size.height * i / 10),
        Offset(size.width, size.height * i / 10),
        linePaint,
      );
      canvas.drawLine(
        Offset(size.width * i / 10, 0),
        Offset(size.width * i / 10, size.height),
        linePaint,
      );
    }
    
    // Draw route line
    final routePaint = Paint()
      ..color = AppColors.yellow90
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(size.width * 0.3, size.height * 0.7);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.4,
      size.width * 0.7,
      size.height * 0.3,
    );
    
    canvas.drawPath(path, routePaint);
    
    // Draw start and end points
    final pointPaint = Paint()
      ..color = AppColors.yellow90
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(
      Offset(size.width * 0.3, size.height * 0.7),
      8,
      pointPaint,
    );
    
    pointPaint.color = Colors.red;
    canvas.drawCircle(
      Offset(size.width * 0.7, size.height * 0.3),
      8,
      pointPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _SearchMapPainter oldDelegate) {
    return oldDelegate.isConnecting != isConnecting;
  }
}
