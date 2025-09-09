import 'package:cloud_firestore/cloud_firestore.dart';
import '../domain/models/booking.dart';
import '../services/firebase_providers.dart';
import '../services/functions_service.dart';

class BookingRepository {
  final _fns = FunctionsService(fns);

  Stream<List<Booking>> watchMyBookings(String uid) => db
      .collection('bookings')
      .where('userId', isEqualTo: uid)
      .orderBy('start', descending: true)
      .snapshots()
      .map(
        (s) => s.docs.map((d) => Booking.fromMap(d.id, d.data())).toList(),
      );

  Future<String> create(String carId, DateTime start, DateTime end) async {
    final res = await _fns.createBooking(
      carId: carId,
      start: start,
      end: end,
    );
    return (res['bookingId'] ?? '') as String;
  }

  Future<void> cancel(String bookingId) => _fns.cancelBooking(bookingId);
}
