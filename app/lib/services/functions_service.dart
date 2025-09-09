import 'package:cloud_functions/cloud_functions.dart';

class FunctionsService {
  final FirebaseFunctions _fns;
  FunctionsService(this._fns);

  Future<void> registerDeviceToken(String token, {String? platform}) async {
    await _fns.httpsCallable('registerDeviceToken').call({
      'token': token,
      'platform': platform,
    });
  }

  Future<Map<String, dynamic>> createBooking({
    required String carId,
    required DateTime start,
    required DateTime end,
    String? idempotencyKey,
  }) async {
    final resp = await _fns.httpsCallable('createBooking').call({
      'carId': carId,
      'startIso': start.toIso8601String(),
      'endIso': end.toIso8601String(),
      'idempotencyKey': idempotencyKey,
    });
    return Map<String, dynamic>.from(resp.data as Map);
  }

  Future<void> cancelBooking(String bookingId) async {
    await _fns.httpsCallable('cancelBooking').call({'bookingId': bookingId});
  }

  Future<void> updateProfile({
    required String displayName,
    String? photoURL,
  }) async {
    await _fns.httpsCallable('updateProfile').call({
      'displayName': displayName,
      'photoURL': photoURL,
    });
  }
}
