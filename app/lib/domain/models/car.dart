class Car {
  final String id;
  final String brand;
  final String model;
  final int seats;
  final String transmission;
  final String imageUrl;
  final String status;

  Car({
    required this.id,
    required this.brand,
    required this.model,
    required this.seats,
    required this.transmission,
    required this.imageUrl,
    required this.status,
  });

  factory Car.fromMap(String id, Map<String, dynamic> m) => Car(
        id: id,
        brand: m['brand'] ?? '',
        model: m['model'] ?? '',
        seats: (m['seats'] ?? 5) as int,
        transmission: m['transmission'] ?? 'Auto',
        imageUrl: m['imageUrl'] ?? '',
        status: m['status'] ?? 'active',
      );
}
