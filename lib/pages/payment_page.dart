import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/Button.dart';
import 'booking_confirmation.dart';

class PaymentPage extends StatefulWidget {
  final Hostel hostel;
  final RoomType room;

  const PaymentPage({super.key, required this.hostel, required this.room});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  String _method = 'Mobile Money';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment'), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Label(text: 'Booking Summary', fontSize: 16),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: AppColors.line),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  _row('Hostel', widget.hostel.name),
                  _row('Room', widget.room.name),
                  const Divider(),
                  _row('Total Amount',
                      'GH₵ ${widget.room.price.toStringAsFixed(2)}',
                      bold: true),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Label(text: 'Payment Method', fontSize: 16),
            const SizedBox(height: 12),
            for (final method in ['Mobile Money', 'Bank Transfer', 'Card (Coming Soon)'])
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: RadioListTile<String>(
                  value: method,
                  groupValue: _method,
                  activeColor: Primary,
                  onChanged: method.contains('Coming Soon')
                      ? null
                      : (value) => setState(() => _method = value!),
                  title: Text(method),
                  secondary: Icon(
                    method == 'Mobile Money'
                        ? Icons.phone_android
                        : method == 'Bank Transfer'
                            ? Icons.account_balance
                            : Icons.credit_card,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            AppButton(
              text: 'Pay Now',
              Bold: true,
              onPressed: () => Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => BookingConfirmationPage(
                    hostel: widget.hostel,
                    amount: widget.room.price,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Gray)),
          Text(value,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.bold : FontWeight.w600)),
        ],
      ),
    );
  }
}
