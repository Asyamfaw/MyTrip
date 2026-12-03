import 'package:flutter_test/flutter_test.dart';
import 'package:mytrip/controllers/app_controller.dart';
import 'package:mytrip/models/booking.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Phase 2 Foundation', () {
    test('loads 12 destinations and 6 categories from local JSON', () async {
      final controller = AppController();
      await controller.loadInitialData();

      expect(controller.errorMessage, isNull);
      expect(controller.destinations.length, 12);
      expect(controller.categories.length, 6);
    });

    test('filters destinations by search query and category', () async {
      final controller = AppController();
      await controller.loadInitialData();

      controller.setSearchQuery('Borobudur');
      expect(controller.filteredDestinations.length, 1);
      expect(controller.filteredDestinations.first.id, 'borobudur');

      controller.clearFilters();
      controller.selectCategory('Pantai');
      expect(controller.filteredDestinations.length, 2);
    });

    test('toggles wishlist without duplicates', () async {
      final controller = AppController();
      await controller.loadInitialData();

      controller.toggleWishlist('borobudur');
      expect(controller.isWishlisted('borobudur'), isTrue);
      expect(controller.wishlistDestinations.length, 1);

      controller.toggleWishlist('borobudur');
      expect(controller.isWishlisted('borobudur'), isFalse);
      expect(controller.wishlistDestinations, isEmpty);
    });

    test('creates booking with automatic totalPrice and validates inputs', () async {
      final controller = AppController();
      await controller.loadInitialData();
      final destination = controller.destinations.first;

      final tomorrow = DateTime.now().add(const Duration(days: 1));
      final booking = controller.createBooking(
        destination: destination,
        visitDate: tomorrow,
        visitorQuantity: 3,
      );

      expect(booking.totalPrice, destination.price * 3);
      expect(booking.status, BookingStatus.upcoming);
      expect(controller.bookings.length, 1);

      controller.cancelBooking(booking.id);
      expect(controller.bookings.first.status, BookingStatus.cancelled);

      expect(
        () => controller.createBooking(
          destination: destination,
          visitDate: DateTime.now().subtract(const Duration(days: 1)),
          visitorQuantity: 1,
        ),
        throwsArgumentError,
      );

      expect(
        () => controller.createBooking(
          destination: destination,
          visitDate: tomorrow,
          visitorQuantity: 0,
        ),
        throwsArgumentError,
      );
    });

    test('allows booking for today and exposes it under upcoming bookings', () async {
      final controller = AppController();
      await controller.loadInitialData();
      final destination = controller.destinations.last;

      final today = DateTime.now();
      final booking = controller.createBooking(
        destination: destination,
        visitDate: today,
        visitorQuantity: 2,
      );

      expect(booking.totalPrice, destination.price * 2);
      expect(
        controller.bookingsByStatus(BookingStatus.upcoming).map((b) => b.id),
        contains(booking.id),
      );

      controller.completeBooking(booking.id);
      expect(
        controller.bookingsByStatus(BookingStatus.completed).map((b) => b.id),
        contains(booking.id),
      );
    });

    test('updates and clears local profile photo path', () {
      final controller = AppController();
      expect(controller.profile.photoPath, isNull);

      controller.updateProfilePhoto('/storage/emulated/0/DCIM/avatar.jpg');
      expect(
        controller.profile.photoPath,
        '/storage/emulated/0/DCIM/avatar.jpg',
      );

      controller.updateProfilePhoto(null);
      expect(controller.profile.photoPath, isNull);
    });
  });
}
