import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/hostel_card.dart';
import '../widgets/hostel_image.dart';
import 'booking_details.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  String _tab = 'Upcoming';
  final _bookings = sampleBookings();

  List<Booking> get _visible => _bookings.where((b) {
        return switch (_tab) {
          'Upcoming' => b.status == 'Confirmed',
          'Pending' => b.status == 'Pending',
          _ => b.status == 'Completed',
        };
      }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('My Bookings',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                children: [
                  for (final tab in ['Upcoming', 'Pending', 'Completed'])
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
                          return InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    BookingDetailsPage(booking: booking),
                              ),
                            ),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: AppColors.line),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  const HostelImage(width: 72, height: 72),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(booking.hostel,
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
                                              color: Primary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  StatusChip(status: booking.status),
                                ],
                              ),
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
