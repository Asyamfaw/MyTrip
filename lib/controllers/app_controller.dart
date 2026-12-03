import 'package:flutter/foundation.dart' hide Category;

import '../data/destination_repository.dart';
import '../models/booking.dart';
import '../models/category.dart';
import '../models/destination.dart';

/// Local user profile model for MyTrip.
class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.city,
    this.photoPath,
  });

  final String name;
  final String email;
  final String phone;
  final String city;
  final String? photoPath;

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? city,
    String? photoPath,
    bool clearPhoto = false,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      photoPath: clearPhoto ? null : (photoPath ?? this.photoPath),
    );
  }
}

/// Central state controller for MyTrip using ChangeNotifier.
class AppController extends ChangeNotifier {
  AppController({DestinationRepository? repository})
      : _repository = repository ?? const DestinationRepository();

  final DestinationRepository _repository;

  List<Destination> _destinations = const [];
  List<Category> _categories = const [];
  final Set<String> _wishlistIds = <String>{};
  final List<Booking> _bookings = <Booking>[];

  String _searchQuery = '';
  String? _selectedCategory;
  bool _isLoading = false;
  String? _errorMessage;

  UserProfile _profile = const UserProfile(
    name: 'Rizky Pratama',
    email: 'rizky.pratama@mytrip.id',
    phone: '+62 812-3456-7890',
    city: 'Yogyakarta, Indonesia',
  );

  List<Destination> get destinations => _destinations;
  List<Category> get categories => _categories;
  Set<String> get wishlistIds => Set.unmodifiable(_wishlistIds);
  List<Booking> get bookings => List.unmodifiable(_bookings);
  String get searchQuery => _searchQuery;
  String? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  UserProfile get profile => _profile;

  /// Destinations filtered by [searchQuery] and [selectedCategory].
  List<Destination> get filteredDestinations {
    final query = _searchQuery.trim().toLowerCase();
    return _destinations.where((destination) {
      final matchesCategory = _selectedCategory == null ||
          _selectedCategory!.isEmpty ||
          destination.category.toLowerCase() == _selectedCategory!.toLowerCase();
      final matchesQuery = query.isEmpty ||
          destination.name.toLowerCase().contains(query) ||
          destination.location.toLowerCase().contains(query);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  /// Top-rated destinations for Home screen.
  List<Destination> get popularDestinations {
    final sorted = List<Destination>.from(_destinations)
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return sorted.take(5).toList();
  }

  /// Destinations saved in wishlist.
  List<Destination> get wishlistDestinations {
    return _destinations.where((d) => _wishlistIds.contains(d.id)).toList();
  }

  bool isWishlisted(String destinationId) => _wishlistIds.contains(destinationId);

  Future<void> loadInitialData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _repository.loadDestinations(),
        _repository.loadCategories(),
      ]);
      _destinations = results[0] as List<Destination>;
      _categories = results[1] as List<Category>;
    } catch (error) {
      _errorMessage = 'Gagal memuat data destinasi: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void selectCategory(String? categoryName) {
    if (_selectedCategory == categoryName) return;
    _selectedCategory = categoryName;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedCategory = null;
    notifyListeners();
  }

  void toggleWishlist(String destinationId) {
    if (_wishlistIds.contains(destinationId)) {
      _wishlistIds.remove(destinationId);
    } else {
      _wishlistIds.add(destinationId);
    }
    notifyListeners();
  }

  /// Creates a booking after validating visit date and visitor quantity.
  Booking createBooking({
    required Destination destination,
    required DateTime visitDate,
    required int visitorQuantity,
  }) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final selectedDay = DateTime(visitDate.year, visitDate.month, visitDate.day);

    if (selectedDay.isBefore(today)) {
      throw ArgumentError('Tanggal kunjungan tidak boleh berada di masa lalu.');
    }
    if (visitorQuantity < 1) {
      throw ArgumentError('Jumlah pengunjung minimal 1 orang.');
    }

    final totalPrice = destination.price * visitorQuantity;
    final bookingId = 'MTP-${now.millisecondsSinceEpoch.toString().substring(7)}';
    final booking = Booking(
      id: bookingId,
      destinationId: destination.id,
      destinationName: destination.name,
      destinationLocation: destination.location,
      destinationImageUrl: destination.imageUrl,
      visitDate: selectedDay,
      visitorQuantity: visitorQuantity,
      pricePerVisitor: destination.price,
      totalPrice: totalPrice,
      status: BookingStatus.upcoming,
      createdAt: now,
    );

    _bookings.insert(0, booking);
    notifyListeners();
    return booking;
  }

  void cancelBooking(String bookingId) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) return;
    _bookings[index] = _bookings[index].copyWith(status: BookingStatus.cancelled);
    notifyListeners();
  }

  void completeBooking(String bookingId) {
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index == -1) return;
    _bookings[index] = _bookings[index].copyWith(status: BookingStatus.completed);
    notifyListeners();
  }

  BookingStatus _effectiveStatus(Booking booking) {
    if (booking.status == BookingStatus.upcoming) {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final visitDay = DateTime(
        booking.visitDate.year,
        booking.visitDate.month,
        booking.visitDate.day,
      );
      if (visitDay.isBefore(today)) {
        return BookingStatus.completed;
      }
    }
    return booking.status;
  }

  List<Booking> bookingsByStatus(BookingStatus status) {
    return _bookings
        .map((b) => b.copyWith(status: _effectiveStatus(b)))
        .where((b) => b.status == status)
        .toList();
  }

  void updateProfile({
    required String name,
    required String email,
    required String phone,
    required String city,
  }) {
    _profile = _profile.copyWith(
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      city: city.trim(),
    );
    notifyListeners();
  }

  void updateProfilePhoto(String? photoPath) {
    _profile = (photoPath == null || photoPath.trim().isEmpty)
        ? _profile.copyWith(clearPhoto: true)
        : _profile.copyWith(photoPath: photoPath.trim());
    notifyListeners();
  }
}
