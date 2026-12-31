import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/Button.dart';
import 'payment_page.dart';

class BookingSelectRoomPage extends StatefulWidget {
  final Hostel hostel;

  const BookingSelectRoomPage({super.key, required this.hostel});

  @override
  State<BookingSelectRoomPage> createState() => _BookingSelectRoomPageState();
}

class _BookingSelectRoomPageState extends State<BookingSelectRoomPage> {
  final _rooms = sampleRooms();
  int _selected = 0;
  DateTime? _checkIn;
  DateTime? _checkOut;
  String? _error;

  Future<void> _pickDate(bool checkIn) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked == null) return;
    setState(() => checkIn ? _checkIn = picked : _checkOut = picked);
  }

  String _label(DateTime? date) =>
      date == null ? 'Select date' : '${date.day}/${date.month}/${date.year}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.hostel.name), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(true),
                    icon: const Icon(Icons.calendar_month),
                    label: Text('Check-in\n${_label(_checkIn)}'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(false),
                    icon: const Icon(Icons.calendar_month),
                    label: Text('Check-out\n${_label(_checkOut)}'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Label(text: 'Room Type', fontSize: 16),
            const SizedBox(height: 12),
            for (var i = 0; i < _rooms.length; i++)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: _selected == i ? Primary : AppColors.line,
                    width: _selected == i ? 1.5 : 1,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: RadioListTile<int>(
                  value: i,
                  groupValue: _selected,
                  activeColor: Primary,
                  onChanged: _rooms[i].available
                      ? (value) => setState(() => _selected = value!)
                      : null,
                  title: Text(_rooms[i].name),
                  subtitle: Text(_rooms[i].available
                      ? '${_rooms[i].totalRooms} rooms'
                      : 'Fully booked'),
                  secondary: Text(
                    'GH₵ ${_rooms[i].price.toStringAsFixed(0)}/month',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Primary),
                  ),
                ),
              ),
            if (_error != null) ...[
              Text(_error!, style: const TextStyle(color: Colors.red)),
              const SizedBox(height: 12),
            ],
            AppButton(
              text: 'Continue',
              Bold: true,
              onPressed: () {
                if (_checkIn == null || _checkOut == null) {
                  setState(() => _error = 'Select check-in and check-out dates.');
                  return;
                }
                if (!_checkOut!.isAfter(_checkIn!)) {
                  setState(() => _error = 'Check-out must be after check-in.');
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaymentPage(
                      hostel: widget.hostel,
                      room: _rooms[_selected],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
