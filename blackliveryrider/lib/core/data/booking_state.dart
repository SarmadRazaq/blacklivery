import 'package:flutter/foundation.dart';
import 'mock_data.dart';

class BookingState extends ChangeNotifier {
  static final BookingState _instance = BookingState._internal();
  factory BookingState() => _instance;
  BookingState._internal();

  final MockDataRepository _repository = MockDataRepository();

  // Booking flow state
  Location? _pickupLocation;
  Location? _dropoffLocation;
  DateTime _scheduledTime = DateTime.now();
  bool _isPickupNow = true;
  bool _isForSomeoneElse = false;
  String? _recipientName;
  String? _recipientPhone;
  RideOption? _selectedRideOption;
  Booking? _currentBooking;
  Driver? _assignedDriver;
  String _bookingStatus = 'idle'; // idle, selecting_ride, confirming, searching_driver, driver_assigned, arriving, in_progress, completed

  // Getters
  Location? get pickupLocation => _pickupLocation;
  Location? get dropoffLocation => _dropoffLocation;
  DateTime get scheduledTime => _scheduledTime;
  bool get isPickupNow => _isPickupNow;
  bool get isForSomeoneElse => _isForSomeoneElse;
  String? get recipientName => _recipientName;
  String? get recipientPhone => _recipientPhone;
  RideOption? get selectedRideOption => _selectedRideOption;
  Booking? get currentBooking => _currentBooking;
  Driver? get assignedDriver => _assignedDriver;
  String get bookingStatus => _bookingStatus;
  
  List<Location> get recentLocations => _repository.recentLocations;
  List<SavedPlace> get savedPlaces => _repository.savedPlaces;
  List<RideOption> get rideOptions => _repository.rideOptions;
  Location get currentLocation => _repository.currentLocation;

  // Check if ready to select ride
  bool get canSelectRide => _pickupLocation != null && _dropoffLocation != null;

  // Get estimated distance
  double get estimatedDistance {
    if (_pickupLocation == null || _dropoffLocation == null) return 0;
    return _repository.calculateDistance(_pickupLocation!, _dropoffLocation!);
  }

  // Get formatted scheduled time
  String get formattedScheduledTime {
    if (_isPickupNow) return 'Pickup Now';
    
    final now = DateTime.now();
    final isToday = _scheduledTime.day == now.day && 
                    _scheduledTime.month == now.month && 
                    _scheduledTime.year == now.year;
    
    final hour = _scheduledTime.hour;
    final minute = _scheduledTime.minute;
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final timeStr = '$displayHour:${minute.toString().padLeft(2, '0')} $period';
    
    if (isToday) {
      return 'Today at $timeStr';
    } else {
      final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
      return '${days[_scheduledTime.weekday - 1]} at $timeStr';
    }
  }

  // Actions
  void setPickupLocation(Location? location) {
    _pickupLocation = location;
    notifyListeners();
  }

  void setDropoffLocation(Location? location) {
    _dropoffLocation = location;
    notifyListeners();
  }

  void useCurrentLocation() {
    _pickupLocation = _repository.currentLocation;
    notifyListeners();
  }

  void setScheduledTime(DateTime time, {bool isNow = false}) {
    _scheduledTime = time;
    _isPickupNow = isNow;
    notifyListeners();
  }

  void setForSomeoneElse(bool value, {String? name, String? phone}) {
    _isForSomeoneElse = value;
    _recipientName = name;
    _recipientPhone = phone;
    notifyListeners();
  }

  void selectRideOption(RideOption option) {
    _selectedRideOption = option;
    _bookingStatus = 'selecting_ride';
    notifyListeners();
  }

  // Search locations
  List<Location> searchLocations(String query) {
    return _repository.searchLocations(query);
  }

  // Confirm booking
  Future<Booking> confirmBooking() async {
    if (_pickupLocation == null || _dropoffLocation == null || _selectedRideOption == null) {
      throw Exception('Missing booking details');
    }

    _bookingStatus = 'confirming';
    notifyListeners();

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    _currentBooking = _repository.createBooking(
      pickup: _pickupLocation!,
      dropoff: _dropoffLocation!,
      rideOption: _selectedRideOption!,
      scheduledTime: _isPickupNow ? DateTime.now() : _scheduledTime,
      isForSomeoneElse: _isForSomeoneElse,
      recipientName: _recipientName,
      recipientPhone: _recipientPhone,
    );

    _bookingStatus = 'searching_driver';
    notifyListeners();

    return _currentBooking!;
  }

  // Find driver (simulated)
  Future<Driver> findDriver() async {
    _bookingStatus = 'searching_driver';
    notifyListeners();

    // Simulate driver search
    await Future.delayed(const Duration(seconds: 3));

    _assignedDriver = _repository.assignDriver();
    _bookingStatus = 'driver_assigned';
    
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(
        driver: _assignedDriver,
        status: 'confirmed',
      );
    }
    
    notifyListeners();
    return _assignedDriver!;
  }

  // Update booking status
  void updateBookingStatus(String status) {
    _bookingStatus = status;
    if (_currentBooking != null) {
      _currentBooking = _currentBooking!.copyWith(status: status);
    }
    notifyListeners();
  }

  // Cancel booking
  void cancelBooking() {
    _currentBooking = null;
    _assignedDriver = null;
    _bookingStatus = 'idle';
    notifyListeners();
  }

  // Reset booking flow
  void resetBookingFlow() {
    _pickupLocation = null;
    _dropoffLocation = null;
    _selectedRideOption = null;
    _isForSomeoneElse = false;
    _recipientName = null;
    _recipientPhone = null;
    _isPickupNow = true;
    _scheduledTime = DateTime.now();
    _currentBooking = null;
    _assignedDriver = null;
    _bookingStatus = 'idle';
    notifyListeners();
  }

  // Add to recent locations
  void addToRecentLocations(Location location) {
    final existing = _repository.recentLocations.indexWhere((l) => l.id == location.id);
    if (existing != -1) {
      _repository.recentLocations.removeAt(existing);
    }
    _repository.recentLocations.insert(0, Location(
      id: location.id,
      name: location.name,
      address: location.address,
      latitude: location.latitude,
      longitude: location.longitude,
      lastUsed: DateTime.now(),
    ));
    // Keep only last 10 recent locations
    if (_repository.recentLocations.length > 10) {
      _repository.recentLocations.removeLast();
    }
  }
}
