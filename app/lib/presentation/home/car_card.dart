import 'package:flutter/material.dart';
import '../../domain/models/car.dart';

class CarCard extends StatelessWidget {
  final Car car;
  final VoidCallback onBook;
  const CarCard({super.key, required this.car, required this.onBook});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onBook,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (car.imageUrl.isNotEmpty)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.network(car.imageUrl, fit: BoxFit.cover),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${car.brand} ${car.model}',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${car.seats} seats • ${car.transmission}'),
                      ],
                    ),
                  ),
                  FilledButton(onPressed: onBook, child: const Text('Book')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
