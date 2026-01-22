// Mock data models and repository for the taxi app

class Location {
  final String id;
  final String name;
  final String address;
  final double latitude;
  final double longitude;
  final DateTime? lastUsed;

  Location({
    required this.id,
    required this.name,
    required this.address,
    required this.latitude,
    required this.longitude,
    this.lastUsed,
  });
}

class SavedPlace {
  final String id;
  final String name;
  final String address;
  final String type; // 'home', 'work', 'other'
  final double latitude;
  final double longitude;

  SavedPlace({
    required this.id,
    required this.name,
    required this.address,
    required this.type,
    required this.latitude,
    required this.longitude,
  });
}

class RideOption {
  final String id;
  final String name;
  final String description;
  final String iconPath;
  final double basePrice;
  final double pricePerKm;
  final int estimatedMinutes;
  final int capacity;

  RideOption({
    required this.id,
    required this.name,
    required this.description,
    required this.iconPath,
    required this.basePrice,
    required this.pricePerKm,
    required this.estimatedMinutes,
    required this.capacity,
  });

  double calculatePrice(double distanceKm) {
    return basePrice + (pricePerKm * distanceKm);
  }
}

class Driver {
  final String id;
  final String name;
  final String photoUrl;
  final double rating;
  final int totalRides;
  final String carModel;
  final String carColor;
  final String licensePlate;

  Driver({
    required this.id,
    required this.name,
    required this.photoUrl,
    required this.rating,
    required this.totalRides,
    required this.carModel,
    required this.carColor,
    required this.licensePlate,
  });
}

class Booking {
  final String id;
  final Location pickup;
  final Location dropoff;
  final RideOption rideOption;
  final Driver? driver;
  final DateTime scheduledTime;
  final double estimatedPrice;
  final double distanceKm;
  final String status; // 'pending', 'confirmed', 'arriving', 'in_progress', 'completed', 'cancelled'
  final bool isForSomeoneElse;
  final String? recipientName;
  final String? recipientPhone;

  Booking({
    required this.id,
    required this.pickup,
    required this.dropoff,
    required this.rideOption,
    this.driver,
    required this.scheduledTime,
    required this.estimatedPrice,
    required this.distanceKm,
    required this.status,
    this.isForSomeoneElse = false,
    this.recipientName,
    this.recipientPhone,
  });

  Booking copyWith({
    String? id,
    Location? pickup,
    Location? dropoff,
    RideOption? rideOption,
    Driver? driver,
    DateTime? scheduledTime,
    double? estimatedPrice,
    double? distanceKm,
    String? status,
    bool? isForSomeoneElse,
    String? recipientName,
    String? recipientPhone,
  }) {
    return Booking(
      id: id ?? this.id,
      pickup: pickup ?? this.pickup,
      dropoff: dropoff ?? this.dropoff,
      rideOption: rideOption ?? this.rideOption,
      driver: driver ?? this.driver,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      estimatedPrice: estimatedPrice ?? this.estimatedPrice,
      distanceKm: distanceKm ?? this.distanceKm,
      status: status ?? this.status,
      isForSomeoneElse: isForSomeoneElse ?? this.isForSomeoneElse,
      recipientName: recipientName ?? this.recipientName,
      recipientPhone: recipientPhone ?? this.recipientPhone,
    );
  }
}

// Mock Data Repository
class MockDataRepository {
  static final MockDataRepository _instance = MockDataRepository._internal();
  factory MockDataRepository() => _instance;
  MockDataRepository._internal();

  // Current user location
  Location currentLocation = Location(
    id: 'current',
    name: 'Current Location',
    address: '123 Main Street, New York, NY 10001',
    latitude: 40.7128,
    longitude: -74.0060,
  );

  // Recent locations
  final List<Location> recentLocations = [
    Location(
      id: '1',
      name: 'Marshall Ave',
      address: 'Marshall Ave, Mitchell, SD 57301, USA',
      latitude: 43.7094,
      longitude: -98.0298,
      lastUsed: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    Location(
      id: '2',
      name: 'Park Ave',
      address: 'Park Ave, Bronx, NY 10451, USA',
      latitude: 40.8176,
      longitude: -73.9219,
      lastUsed: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Location(
      id: '3',
      name: 'Chicago Hotel',
      address: '4756 W 63rd Chicago, IN 60629, USA',
      latitude: 41.7769,
      longitude: -87.7297,
      lastUsed: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Location(
      id: '4',
      name: 'Times Square',
      address: 'Manhattan, NY 10036, USA',
      latitude: 40.7580,
      longitude: -73.9855,
      lastUsed: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Location(
      id: '5',
      name: 'Central Park',
      address: 'New York, NY 10024, USA',
      latitude: 40.7829,
      longitude: -73.9654,
      lastUsed: DateTime.now().subtract(const Duration(days: 5)),
    ),
  ];

  // Saved places
  final List<SavedPlace> savedPlaces = [
    SavedPlace(
      id: 'home',
      name: 'Home',
      address: '456 Oak Street, Brooklyn, NY 11201',
      type: 'home',
      latitude: 40.6892,
      longitude: -73.9857,
    ),
    SavedPlace(
      id: 'work',
      name: 'Work',
      address: '789 Business Ave, Manhattan, NY 10022',
      type: 'work',
      latitude: 40.7614,
      longitude: -73.9776,
    ),
    SavedPlace(
      id: 'gym',
      name: 'Gym',
      address: 'Fitness Center, 321 Health Blvd',
      type: 'other',
      latitude: 40.7489,
      longitude: -73.9680,
    ),
  ];

  // Ride options
  final List<RideOption> rideOptions = [
    RideOption(
      id: 'economy',
      name: 'Economy',
      description: 'Affordable rides for everyday',
      iconPath: 'assets/images/car_economy.png',
      basePrice: 5.0,
      pricePerKm: 1.2,
      estimatedMinutes: 5,
      capacity: 4,
    ),
    RideOption(
      id: 'comfort',
      name: 'Comfort',
      description: 'Newer cars with extra legroom',
      iconPath: 'assets/images/car_comfort.png',
      basePrice: 8.0,
      pricePerKm: 1.8,
      estimatedMinutes: 3,
      capacity: 4,
    ),
    RideOption(
      id: 'premium',
      name: 'Premium',
      description: 'Luxury vehicles for special occasions',
      iconPath: 'assets/images/car_premium.png',
      basePrice: 15.0,
      pricePerKm: 2.5,
      estimatedMinutes: 4,
      capacity: 4,
    ),
    RideOption(
      id: 'xl',
      name: 'XL',
      description: 'Spacious rides for groups',
      iconPath: 'assets/images/car_xl.png',
      basePrice: 12.0,
      pricePerKm: 2.0,
      estimatedMinutes: 7,
      capacity: 6,
    ),
  ];

  // Mock drivers
  final List<Driver> availableDrivers = [
    Driver(
      id: 'd1',
      name: 'Michael Johnson',
      photoUrl: 'https://randomuser.me/api/portraits/men/32.jpg',
      rating: 4.9,
      totalRides: 1250,
      carModel: 'Toyota Camry',
      carColor: 'Black',
      licensePlate: 'ABC 1234',
    ),
    Driver(
      id: 'd2',
      name: 'Sarah Williams',
      photoUrl: 'https://randomuser.me/api/portraits/women/44.jpg',
      rating: 4.8,
      totalRides: 890,
      carModel: 'Honda Accord',
      carColor: 'Silver',
      licensePlate: 'XYZ 5678',
    ),
    Driver(
      id: 'd3',
      name: 'David Chen',
      photoUrl: 'https://randomuser.me/api/portraits/men/52.jpg',
      rating: 4.95,
      totalRides: 2100,
      carModel: 'Mercedes E-Class',
      carColor: 'White',
      licensePlate: 'LUX 9999',
    ),
  ];

  // Current booking state
  Booking? currentBooking;

  // Calculate distance between two locations (simplified mock)
  double calculateDistance(Location from, Location to) {
    // Mock distance calculation - in real app would use Haversine formula
    final latDiff = (from.latitude - to.latitude).abs();
    final lonDiff = (from.longitude - to.longitude).abs();
    return (latDiff + lonDiff) * 111; // Rough km conversion
  }

  // Search locations
  List<Location> searchLocations(String query) {
    if (query.isEmpty) return recentLocations;
    
    final lowerQuery = query.toLowerCase();
    return recentLocations.where((loc) =>
      loc.name.toLowerCase().contains(lowerQuery) ||
      loc.address.toLowerCase().contains(lowerQuery)
    ).toList();
  }

  // Get estimated arrival time
  String getEstimatedArrival(int minutes) {
    final arrival = DateTime.now().add(Duration(minutes: minutes));
    final hour = arrival.hour;
    final minute = arrival.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return '$displayHour:${minute.toString().padLeft(2, '0')} $period';
  }

  // Create a new booking
  Booking createBooking({
    required Location pickup,
    required Location dropoff,
    required RideOption rideOption,
    required DateTime scheduledTime,
    bool isForSomeoneElse = false,
    String? recipientName,
    String? recipientPhone,
  }) {
    final distance = calculateDistance(pickup, dropoff);
    final price = rideOption.calculatePrice(distance);
    
    currentBooking = Booking(
      id: 'BK${DateTime.now().millisecondsSinceEpoch}',
      pickup: pickup,
      dropoff: dropoff,
      rideOption: rideOption,
      scheduledTime: scheduledTime,
      estimatedPrice: price,
      distanceKm: distance,
      status: 'pending',
      isForSomeoneElse: isForSomeoneElse,
      recipientName: recipientName,
      recipientPhone: recipientPhone,
    );
    
    return currentBooking!;
  }

  // Assign a driver (mock)
  Driver assignDriver() {
    return availableDrivers[DateTime.now().millisecond % availableDrivers.length];
  }
}
