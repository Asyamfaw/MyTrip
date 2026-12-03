/// Booking lifecycle status supported by MyTrip.
enum BookingStatus {
  upcoming('Upcoming'),
  completed('Completed'),
  cancelled('Cancelled');

  const BookingStatus(this.label);
  final String label;
}

/// Represents a simulated ticket booking stored in memory.
class Booking {
  const Booking({
    required this.id,
    required this.destinationId,
    required this.destinationName,
    required this.destinationLocation,
    required this.destinationImageUrl,
    required this.visitDate,
    required this.visitorQuantity,
    required this.pricePerVisitor,
    required this.totalPrice,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String destinationId;
  final String destinationName;
  final String destinationLocation;
  final String destinationImageUrl;
  final DateTime visitDate;
  final int visitorQuantity;
  final int pricePerVisitor;
  final int totalPrice;
  final BookingStatus status;
  final DateTime createdAt;

  Booking copyWith({
    BookingStatus? status,
  }) {
    return Booking(
      id: id,
      destinationId: destinationId,
      destinationName: destinationName,
      destinationLocation: destinationLocation,
      destinationImageUrl: destinationImageUrl,
      visitDate: visitDate,
      visitorQuantity: visitorQuantity,
      pricePerVisitor: pricePerVisitor,
      totalPrice: totalPrice,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
