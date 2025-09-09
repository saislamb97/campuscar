import '../data/booking_repository.dart';

class BookingController {
  final BookingRepository _repo = BookingRepository();

  Stream watchMyBookings(String uid) => _repo.watchMyBookings(uid);

  Future<String> create(String carId, DateTime start, DateTime end) =>
      _repo.create(carId, start, end);

  Future<void> cancel(String bookingId) => _repo.cancel(bookingId);
}
