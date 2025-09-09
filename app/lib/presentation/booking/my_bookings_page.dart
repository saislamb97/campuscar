import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../application/booking_controller.dart';
import '../../domain/models/booking.dart';

class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final ctrl = BookingController();

    return Scaffold(
      appBar: AppBar(title: const Text('My bookings')),
      body: StreamBuilder<List<Booking>>(
        stream: ctrl.watchMyBookings(uid).cast<List<Booking>>(),
        builder: (ctx, snap) {
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final list = snap.data!;
          if (list.isEmpty) return const Center(child: Text('No bookings yet.'));
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (_, i) {
              final b = list[i];
              return Card(
                child: ListTile(
                  title: Text('${b.carId} • ${b.status}'),
                  subtitle: Text('${b.start} → ${b.end}'),
                  trailing: b.status == 'pending'
                      ? TextButton(
                          onPressed: () => ctrl.cancel(b.id),
                          child: const Text('Cancel'),
                        )
                      : null,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
