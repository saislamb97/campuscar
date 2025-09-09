class Booking {
  final String id;
  final String userId;
  final String carId;
  final DateTime start;
  final DateTime end;
  final String status;

  Booking({
    required this.id,
    required this.userId,
    required this.carId,
    required this.start,
    required this.end,
    required this.status,
  });

  factory Booking.fromMap(String id, Map<String, dynamic> m) => Booking(
        id: id,
        userId: m['userId'],
        carId: m['carId'],
        start: DateTime.parse(m['start']),
        end: DateTime.parse(m['end']),
        status: m['status'] ?? 'pending',
      );
}
