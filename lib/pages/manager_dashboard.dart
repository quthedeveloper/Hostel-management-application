import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/hostel_card.dart';
import '../widgets/statCard.dart';

class ManagerDashboardPage extends StatelessWidget {
  const ManagerDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      const StatCardData(
          id: 'bookings', label: 'Total Bookings', value: '48', changePercent: 12),
      const StatCardData(
          id: 'occupancy', label: 'Occupancy Rate', value: '78%', changePercent: 8),
      const StatCardData(
          id: 'payments', label: 'Pending Payments', value: '6', changePercent: 2),
    ];

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 0, manager: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Good morning, Sarah 👋',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text("Here's what's happening today.",
                  style: TextStyle(color: Gray)),
              const SizedBox(height: 20),
              Row(
                children: [
                  for (final stat in stats)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: StatCard(data: stat),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Recent Bookings',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                  TextButton(
                    onPressed: () =>
                        Navigator.pushNamed(context, '/booking_management'),
                    child: const Text('View All'),
                  ),
                ],
              ),
              for (final booking in sampleBookings())
                InkWell(
                  onTap: () =>
                      Navigator.pushNamed(context, '/booking_management'),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: AppColors.line),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: AppColors.tint,
                        child: Icon(Icons.person, color: Primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(booking.student,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            Text('${booking.checkIn} – ${booking.checkOut}',
                                style: TextStyle(color: Gray, fontSize: 12)),
                            Text('GH₵ ${booking.amount.toStringAsFixed(0)}',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Primary)),
                          ],
                        ),
                      ),
                      StatusChip(status: booking.status),
                    ],
                  ),
                ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
