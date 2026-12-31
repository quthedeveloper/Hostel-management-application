import 'package:flutter/material.dart';

import '../helpers/colors.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  String _tab = 'All';
  bool _newBookings = true;
  bool _payments = true;
  bool _messages = false;

  @override
  Widget build(BuildContext context) {
    final notifications = <(IconData, String, String, bool)>[
      (Icons.book_online, 'New booking received',
          'John Doe booked a Single Room.', true),
      (Icons.payments, 'Payment verified',
          "Sarah Lee's payment confirmed.", true),
      (Icons.message, 'New message', 'A student sent you a message.', false),
      (Icons.settings, 'System update',
          'App version 1.0.0 is available.', false),
    ];
    final visible = _tab == 'All'
        ? notifications
        : notifications.where((n) => n.$4).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Notifications'), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              children: [
                for (final tab in ['All', 'Unread'])
                  ChoiceChip(
                    label: Text(tab),
                    selected: _tab == tab,
                    selectedColor: Primary,
                    labelStyle:
                        TextStyle(color: _tab == tab ? Colors.white : Dark),
                    onSelected: (_) => setState(() => _tab = tab),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            for (final (icon, title, body, _) in visible)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: AppColors.tint,
                      child: Icon(icon, color: Primary),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          Text(body,
                              style: TextStyle(color: Gray, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 12),
            const Text('Notification Settings',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            SwitchListTile(
              title: const Text('New bookings'),
              value: _newBookings,
              activeColor: Primary,
              onChanged: (value) => setState(() => _newBookings = value),
            ),
            SwitchListTile(
              title: const Text('Payments'),
              value: _payments,
              activeColor: Primary,
              onChanged: (value) => setState(() => _payments = value),
            ),
            SwitchListTile(
              title: const Text('Messages'),
              value: _messages,
              activeColor: Primary,
              onChanged: (value) => setState(() => _messages = value),
            ),
          ],
        ),
      ),
    );
  }
}
