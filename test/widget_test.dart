import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:mytrip/controllers/app_controller.dart';
import 'package:mytrip/main.dart';
import 'package:mytrip/models/booking.dart';
import 'package:mytrip/widgets/category_chip.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  Future<void> pumpFrames(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump();
  }

  testWidgets('Phase 3 & 4 full navigation, detail, and booking flow', (
    WidgetTester tester,
  ) async {
    final controller = AppController();
    await controller.loadInitialData();

    final seededBooking = controller.createBooking(
      destination: controller.destinations.first,
      visitDate: DateTime.now().add(const Duration(days: 2)),
      visitorQuantity: 2,
    );

    await tester.pumpWidget(MyTripApp(controller: controller));
    await pumpFrames(tester);

    // 1. Home tab
    expect(find.text('Siap jelajahi Indonesia hari ini?'), findsOneWidget);
    expect(find.text('Kategori Populer'), findsOneWidget);
    expect(find.text('Destinasi Populer'), findsOneWidget);

    // 2. Explore tab: search & category filter
    await tester.tap(find.text('Explore'));
    await pumpFrames(tester);
    expect(find.text('Menampilkan 12 destinasi'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Borobudur');
    await pumpFrames(tester);
    expect(find.text('Menampilkan 1 destinasi'), findsOneWidget);
    expect(find.text('Candi Borobudur'), findsWidgets);

    // 3. Phase 4 flow: Explore -> Destination Detail -> Booking -> Booking Success -> My Trip
    await tester.tap(find.text('Candi Borobudur').last);
    await pumpFrames(tester);
    expect(find.text('Tentang Destinasi'), findsOneWidget);
    expect(find.text('Jam Operasional'), findsOneWidget);
    expect(find.text('Book Now'), findsOneWidget);

    await tester.tap(find.text('Book Now'));
    await pumpFrames(tester);
    expect(find.text('Detail Pemesanan'), findsOneWidget);
    expect(find.text('Confirm Booking'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add_rounded));
    await pumpFrames(tester);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('Rp 100.000'), findsWidgets);

    await tester.tap(find.text('Confirm Booking'));
    await pumpFrames(tester);
    expect(find.text('Metode Pembayaran'), findsOneWidget);
    expect(find.text('Bayar Sekarang'), findsOneWidget);

    await tester.tap(find.text('GoPay'));
    await pumpFrames(tester);
    expect(find.text('Metode: GoPay'), findsOneWidget);

    await tester.tap(find.text('Bayar Sekarang'));
    await pumpFrames(tester);
    expect(find.text('Booking Berhasil!'), findsOneWidget);
    expect(find.text('GoPay'), findsWidgets);
    expect(find.text('2 Pengunjung'), findsWidgets);
    expect(find.text('Rp 100.000'), findsWidgets);
    expect(controller.bookings.length, 2);
    expect(controller.bookings.first.totalPrice, 100000);

    await tester.tap(find.text('Lihat My Trip'));
    await pumpFrames(tester);
    expect(find.text('Upcoming'), findsWidgets);
    expect(find.text(controller.bookings.first.id), findsWidgets);

    // Mark newly created booking as Completed via detail sheet
    final newBookingId = controller.bookings.first.id;
    await tester.ensureVisible(find.text('Lihat Detail').first);
    await tester.tap(find.text('Lihat Detail').first);
    await pumpFrames(tester);
    await tester.ensureVisible(find.text('Tandai Selesai'));
    await tester.tap(find.text('Tandai Selesai'));
    await pumpFrames(tester);

    // Cancel seeded booking in My Trip via detail sheet
    await tester.ensureVisible(find.text('Lihat Detail').first);
    await tester.tap(find.text('Lihat Detail').first);
    await pumpFrames(tester);
    await tester.ensureVisible(find.text('Batalkan'));
    await tester.tap(find.text('Batalkan'));
    await pumpFrames(tester);
    await tester.tap(find.text('Ya, Batalkan'));
    await pumpFrames(tester);

    await tester.tap(find.text('Completed'));
    await pumpFrames(tester);
    expect(find.text(newBookingId), findsOneWidget);

    await tester.tap(find.text('Cancelled'));
    await pumpFrames(tester);
    expect(find.text(seededBooking.id), findsOneWidget);
    expect(controller.bookings.last.status, BookingStatus.cancelled);

    // 4. Explore clear & category filter + Kembali ke Home from Booking Success
    await tester.tap(find.text('Explore'));
    await pumpFrames(tester);
    await tester.tap(find.byIcon(Icons.close_rounded));
    await pumpFrames(tester);
    expect(find.text('Menampilkan 12 destinasi'), findsOneWidget);

    await tester.tap(find.widgetWithText(CategoryChip, 'Pantai'));
    await pumpFrames(tester);
    expect(find.text('Menampilkan 2 destinasi'), findsOneWidget);

    // Open Pantai Kuta -> Book Now -> Confirm Booking -> Bayar Sekarang -> Kembali ke Home
    await tester.tap(find.text('Pantai Kuta').last);
    await pumpFrames(tester);
    await tester.tap(find.text('Book Now'));
    await pumpFrames(tester);
    await tester.tap(find.text('Confirm Booking'));
    await pumpFrames(tester);
    expect(find.text('Metode Pembayaran'), findsOneWidget);
    await tester.tap(find.text('Bayar Sekarang'));
    await pumpFrames(tester);
    expect(find.text('Booking Berhasil!'), findsOneWidget);

    await tester.tap(find.text('Kembali ke Home'));
    await pumpFrames(tester);
    expect(find.text('Siap jelajahi Indonesia hari ini?'), findsOneWidget);

    // 5. Wishlist tab: toggle & empty state
    controller.toggleWishlist('borobudur');
    await tester.tap(find.text('Wishlist'));
    await pumpFrames(tester);
    expect(find.text('1 destinasi tersimpan'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_rounded).first);
    await pumpFrames(tester);
    expect(find.text('0 destinasi tersimpan'), findsOneWidget);
    expect(find.text('Wishlist Masih Kosong'), findsOneWidget);

    // 6. Profile tab: display & local edit
    await tester.tap(find.text('Profile'));
    await pumpFrames(tester);
    expect(find.text('Rizky Pratama'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);

    await tester.tap(find.text('Edit'));
    await pumpFrames(tester);
    final nameField = find.widgetWithText(TextFormField, 'Rizky Pratama');
    await tester.enterText(nameField, 'Andi Wijaya');
    await tester.ensureVisible(find.text('Simpan Perubahan'));
    await tester.tap(find.text('Simpan Perubahan'));
    await pumpFrames(tester);
    expect(find.text('Andi Wijaya'), findsOneWidget);
    expect(controller.profile.name, 'Andi Wijaya');
  });
}
