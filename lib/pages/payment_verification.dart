import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/hostel_card.dart';

class PaymentVerificationPage extends StatefulWidget {
  const PaymentVerificationPage({super.key});

  @override
  State<PaymentVerificationPage> createState() =>
      _PaymentVerificationPageState();
}

class _PaymentVerificationPageState extends State<PaymentVerificationPage> {
  final _payments = sampleBookings();
  final Map<String, String> _decisions = {};
  final _methods = ['Mobile Money', 'Bank Transfer', 'Mobile Money'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
          AppBar(title: const Text('Payment Verification'), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Pending Payments', style: TextStyle(color: Gray)),
            const SizedBox(height: 16),
            for (var i = 0; i < _payments.length; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_payments[i].student,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold)),
                              Text(
                                'GH₵ ${_payments[i].amount.toStringAsFixed(0)} • ${_methods[i]}',
                                style: TextStyle(color: Gray, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        StatusChip(
                            status: _decisions[_payments[i].id] ?? 'Pending'),
                      ],
                    ),
                    if (!_decisions.containsKey(_payments[i].id)) ...[
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.red),
                              onPressed: () => setState(() =>
                                  _decisions[_payments[i].id] = 'Rejected'),
                              child: const Text('Reject'),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green),
                              onPressed: () => setState(() =>
                                  _decisions[_payments[i].id] = 'Verified'),
                              child: const Text('Verify'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
