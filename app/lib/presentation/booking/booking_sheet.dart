import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../application/booking_controller.dart';

class BookingSheet extends StatefulWidget {
  final String carId;
  const BookingSheet({super.key, required this.carId});

  @override
  State<BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<BookingSheet> {
  DateTime? start, end;
  bool _loading = false;
  final ctrl = BookingController();

  Future<void> _pick(bool isStart) async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      firstDate: now,
      lastDate: now.add(const Duration(days: 60)),
      initialDate: now,
    );
    if (date == null) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time == null) return;
    final dt = DateTime(date.year, date.month, date.day, time.hour, time.minute);
    setState(() => isStart ? start = dt : end = dt);
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('MMM d, HH:mm');
    final canSubmit = !_loading && start != null && end != null && start!.isBefore(end!);

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Scaffold(
          appBar: AppBar(title: const Text('New booking')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                ListTile(
                  title: const Text('Start'),
                  subtitle: Text(start == null ? 'Pick start' : fmt.format(start!)),
                  trailing: IconButton(icon: const Icon(Icons.schedule), onPressed: () => _pick(true)),
                ),
                ListTile(
                  title: const Text('End'),
                  subtitle: Text(end == null ? 'Pick end' : fmt.format(end!)),
                  trailing: IconButton(icon: const Icon(Icons.schedule), onPressed: () => _pick(false)),
                ),
                const Spacer(),
                FilledButton.icon(
                  icon: const Icon(Icons.check),
                  label: _loading
                      ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Text('Confirm'),
                  onPressed: canSubmit
                      ? () async {
                          setState(() => _loading = true);
                          try {
                            final id = await ctrl.create(widget.carId, start!, end!);
                            if (mounted) {
                              Navigator.of(context).pop();
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Booked! #$id')));
                            }
                          } catch (e) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
                            }
                          } finally {
                            if (mounted) setState(() => _loading = false);
                          }
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
