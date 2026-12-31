import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/hostel_card.dart';

class BookingManagementPage extends StatefulWidget {
  const BookingManagementPage({super.key});

  @override
  State<BookingManagementPage> createState() => _BookingManagementPageState();
}

class _BookingManagementPageState extends State<BookingManagementPage> {
  String _tab = 'All';
  final _bookings = sampleBookings();

  List<Booking> get _visible => _tab == 'All'
      ? _bookings
      : _bookings.where((b) => b.status == _tab).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 3, manager: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Bookings',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  for (final tab in ['All', 'Pending', 'Confirmed', 'Declined'])
                    ChoiceChip(
                      label: Text(tab),
                      selected: _tab == tab,
                      selectedColor: Primary,
                      labelStyle: TextStyle(
                          color: _tab == tab ? Colors.white : Dark),
                      onSelected: (_) => setState(() => _tab = tab),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _visible.isEmpty
                    ? const Center(child: Text('No bookings in this tab.'))
                    : ListView.separated(
                        itemCount: _visible.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final booking = _visible[index];
                          return Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: AppColors.line),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: AppColors.tint,
                                      child: Icon(Icons.person, color: Primary),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(booking.student,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold)),
                                          Text(
                                              '${booking.checkIn} – ${booking.checkOut}',
                                              style: TextStyle(
                                                  color: Gray, fontSize: 12)),
                                          Text(
                                              'GH₵ ${booking.amount.toStringAsFixed(0)}',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Primary)),
                                        ],
                                      ),
                                    ),
                                    StatusChip(status: booking.status),
                                  ],
                                ),
                                if (booking.status == 'Pending') ...[
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          style: OutlinedButton.styleFrom(
                                              foregroundColor: Colors.red),
                                          onPressed: () => setState(() =>
                                              booking.status = 'Declined'),
                                          child: const Text('Decline'),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.green),
                                          onPressed: () => setState(() =>
                                              booking.status = 'Confirmed'),
                                          child: const Text('Approve'),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
