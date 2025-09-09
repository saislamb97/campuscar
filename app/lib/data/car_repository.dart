import '../domain/models/car.dart';
import '../services/firebase_providers.dart';

class CarRepository {
  Stream<List<Car>> watchActiveCars() => db
      .collection('cars')
      .where('status', isEqualTo: 'active')
      .snapshots()
      .map((snap) => snap.docs.map((d) => Car.fromMap(d.id, d.data())).toList());
}
