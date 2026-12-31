import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/Button.dart';

class BookingConfirmationPage extends StatelessWidget {
  final Hostel hostel;
  final double amount;

  const BookingConfirmationPage({
    super.key,
    required this.hostel,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              CircleAvatar(
                radius: 44,
                backgroundColor: Primary,
                child: const Icon(Icons.check, color: Colors.white, size: 48),
              ),
              const SizedBox(height: 24),
              const Text(
                'Booking Confirmed!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              Text(
                'Your booking has been successfully made. '
                'A confirmation has been sent to your email.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Gray),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    _line('Booking ID', '#RES123456'),
                    _line('Hostel', hostel.name),
                    _line('Amount Paid', 'GH₵ ${amount.toStringAsFixed(2)}'),
                  ],
                ),
              ),
              const Spacer(),
              AppButton(
                text: 'View My Bookings',
                Bold: true,
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/my_bookings'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Gray)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
