import '../data/car_repository.dart';

class CarsController {
  final _repo = CarRepository();
  Stream watchActiveCars() => _repo.watchActiveCars();
}
