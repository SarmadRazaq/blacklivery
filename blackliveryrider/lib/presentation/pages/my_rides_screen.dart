import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/data/mock_data.dart';
import '../widgets/bottom_nav_bar.dart';
import 'ride_details_screen.dart';
import 'modify_ride_screen.dart';
import 'home_screen.dart';

class MyRidesScreen extends StatefulWidget {
  const MyRidesScreen({super.key});

  @override
  State<MyRidesScreen> createState() => _MyRidesScreenState();
}

class _MyRidesScreenState extends State<MyRidesScreen> {
  int _selectedTabIndex = 0; // 0 = Rides, 1 = Delivery
  int _selectedNavIndex = 1; // Rides tab in bottom nav

  // Mock data for rides history
  final List<RideHistoryItem> _scheduledRides = [
    RideHistoryItem(
      id: 'sr1',
      pickupAddress: '1403 Duqube Rd North Chicago',
      dropoffAddress: '7903 S May St Chicago #6052...',
      date: DateTime.now().add(const Duration(days: 1)),
      time: '14:00',
      price: 690,
      status: 'scheduled',
      driver: null,
      rideType: 'Economy',
    ),
    RideHistoryItem(
      id: 'sr2',
      pickupAddress: '1403 Duqube Rd North Chicago',
      dropoffAddress: '7903 S May St Chicago #6052...',
      date: DateTime.now().add(const Duration(days: 3)),
      time: '14:00',
      price: 5500,
      status: 'scheduled',
      driver: null,
      rideType: 'Premium',
    ),
  ];

  final List<RideHistoryItem> _rideHistory = [
    RideHistoryItem(
      id: 'rh1',
      pickupAddress: '28 Nagarowa Clo...',
      dropoffAddress: 'SelfDesign Studio, Shunjlee Court',
      date: DateTime.now().subtract(const Duration(days: 2)),
      time: '14:50',
      price: 4000,
      status: 'completed',
      driver: RideDriver(
        name: 'Seth Eneh',
        rating: 4.5,
        photoUrl: '',
      ),
      rideType: 'Comfort',
    ),
    RideHistoryItem(
      id: 'rh2',
      pickupAddress: '28 Nagarowa Clo...',
      dropoffAddress: 'SelfDesign Studio',
      date: DateTime.now().subtract(const Duration(days: 5)),
      time: '11:30',
      price: 3000,
      status: 'completed',
      driver: RideDriver(
        name: 'Mkaeli Innocent',
        rating: 4.8,
        photoUrl: '',
      ),
      rideType: 'Economy',
    ),
    RideHistoryItem(
      id: 'rh3',
      pickupAddress: 'Hotel 2020...',
      dropoffAddress: 'Airport Terminal',
      date: DateTime.now().subtract(const Duration(days: 7)),
      time: '06:00',
      price: 12500,
      status: 'completed',
      driver: RideDriver(
        name: 'James John',
        rating: 4.9,
        photoUrl: '',
      ),
      rideType: 'Premium',
    ),
    RideHistoryItem(
      id: 'rh4',
      pickupAddress: 'SelfDesign Stud...',
      dropoffAddress: 'Central Mall',
      date: DateTime.now().subtract(const Duration(days: 10)),
      time: '15:20',
      price: 2500,
      status: 'completed',
      driver: RideDriver(
        name: 'Abdullahi John',
        rating: 4.7,
        photoUrl: '',
      ),
      rideType: 'Economy',
    ),
    RideHistoryItem(
      id: 'rh5',
      pickupAddress: 'KingFam Pizza...',
      dropoffAddress: 'Home',
      date: DateTime.now().subtract(const Duration(days: 14)),
      time: '20:30',
      price: 1500,
      status: 'completed',
      driver: RideDriver(
        name: 'James John',
        rating: 4.9,
        photoUrl: '',
      ),
      rideType: 'Economy',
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
                'My Rides',
                style: AppTextStyles.heading2.copyWith(fontSize: 28),
              ),
            ),

            // Rides / Delivery toggle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.inputBg,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTabIndex = 0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: _selectedTabIndex == 0
                                ? AppColors.bgPri
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(22),
                            border: _selectedTabIndex == 0
                                ? Border.all(color: AppColors.inputBorder)
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.directions_car,
                                color: _selectedTabIndex == 0
                                    ? Colors.white
                                    : AppColors.txtInactive,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Rides',
                                style: AppTextStyles.body.copyWith(
                                  color: _selectedTabIndex == 0
                                      ? Colors.white
                                      : AppColors.txtInactive,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedTabIndex = 1),
                        child: Container(
                          decoration: BoxDecoration(
                            color: _selectedTabIndex == 1
                                ? AppColors.bgPri
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(22),
                            border: _selectedTabIndex == 1
                                ? Border.all(color: AppColors.inputBorder)
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.inventory_2_outlined,
                                color: _selectedTabIndex == 1
                                    ? Colors.white
                                    : AppColors.txtInactive,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Delivery',
                                style: AppTextStyles.body.copyWith(
                                  color: _selectedTabIndex == 1
                                      ? Colors.white
                                      : AppColors.txtInactive,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Scheduled rides section
                    if (_scheduledRides.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'Scheduled rides',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.txtInactive,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ..._scheduledRides.map((ride) => _buildScheduledRideCard(ride)),
                      const SizedBox(height: 24),
                    ],

                    // Ride history section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Ride History',
                        style: AppTextStyles.body.copyWith(
                          color: AppColors.txtInactive,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ..._rideHistory.map((ride) => _buildRideHistoryCard(ride)),

                    // Load more
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Text(
                          'Load more...',
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.txtInactive,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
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

  Widget _buildScheduledRideCard(RideHistoryItem ride) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.inputBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.yellow90.withOpacity(0.2),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'Incoming rides',
              style: AppTextStyles.caption.copyWith(
                color: AppColors.yellow90,
                fontSize: 10,
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Locations
          Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppColors.yellow90,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 20,
                    color: AppColors.inputBorder,
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ride.pickupAddress,
                      style: AppTextStyles.body.copyWith(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      ride.dropoffAddress,
                      style: AppTextStyles.body.copyWith(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Date/time and actions
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    color: AppColors.yellow90,
                    size: 14,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _formatDate(ride.date),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.txtInactive,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '\$${ride.price.toStringAsFixed(0)}',
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ModifyRideScreen(ride: ride),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.bgPri,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Text(
                        'Manage trip',
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.yellow90.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Customize',
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.yellow90,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRideHistoryCard(RideHistoryItem ride) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RideDetailsScreen(ride: ride),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.inputBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Row(
          children: [
            // Car image placeholder
            Container(
              width: 70,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.bgPri,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.directions_car,
                color: AppColors.yellow90,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),

            // Ride info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ride.dropoffAddress,
                    style: AppTextStyles.body.copyWith(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  if (ride.driver != null)
                    Row(
                      children: [
                        Icon(
                          Icons.person,
                          color: AppColors.txtInactive,
                          size: 12,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          ride.driver!.name,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.txtInactive,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.star,
                          color: AppColors.yellow90,
                          size: 12,
                        ),
                        Text(
                          ' ${ride.driver!.rating}',
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.txtInactive,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),

            // Price and book again
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.yellow90.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'Book again',
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.yellow90,
                      fontSize: 10,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'N${ride.price.toStringAsFixed(0)}',
                  style: AppTextStyles.body.copyWith(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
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

// Data models for ride history
class RideHistoryItem {
  final String id;
  final String pickupAddress;
  final String dropoffAddress;
  final DateTime date;
  final String time;
  final double price;
  final String status;
  final RideDriver? driver;
  final String rideType;

  RideHistoryItem({
    required this.id,
    required this.pickupAddress,
    required this.dropoffAddress,
    required this.date,
    required this.time,
    required this.price,
    required this.status,
    this.driver,
    required this.rideType,
  });
}

class RideDriver {
  final String name;
  final double rating;
  final String photoUrl;

  RideDriver({
    required this.name,
    required this.rating,
    required this.photoUrl,
  });
}
