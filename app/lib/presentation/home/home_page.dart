import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../application/auth_controller.dart';
import '../../application/cars_controller.dart';
import '../../domain/models/car.dart';
import '../booking/booking_sheet.dart';
import 'car_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final carsCtrl = CarsController();
    final authCtrl = AuthController();

    return Scaffold(
      appBar: AppBar(
        title: const Text('CampusCar'),
        actions: [
          IconButton(onPressed: () => context.go('/bookings'), icon: const Icon(Icons.event)),
          IconButton(onPressed: () => context.go('/profile'), icon: const Icon(Icons.person)),
        ],
      ),
      body: StreamBuilder<List<Car>>(
        stream: carsCtrl.watchActiveCars().cast<List<Car>>(),
        builder: (ctx, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final cars = snap.data ?? const [];
          if (cars.isEmpty) {
            return const Center(child: Text('No cars yet.'));
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: cars.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (_, i) => CarCard(
              car: cars[i],
              onBook: () => showModalBottomSheet(
                context: ctx,
                isScrollControlled: true,
                builder: (_) => BookingSheet(carId: cars[i].id),
              ),
            ),
          );
        },
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('CampusCar')),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sign out'),
              onTap: () async {
                await authCtrl.signOut();
                if (context.mounted) context.go('/signin');
              },
            ),
          ],
        ),
      ),
    );
  }
}
