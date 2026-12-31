import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/Button.dart';
import '../widgets/textFormField.dart';

class AddEditRoomPage extends StatefulWidget {
  const AddEditRoomPage({super.key});

  @override
  State<AddEditRoomPage> createState() => _AddEditRoomPageState();
}

class _AddEditRoomPageState extends State<AddEditRoomPage> {
  String _type = 'Single Room';
  final _price = TextEditingController();
  final _totalRooms = TextEditingController();
  final _capacity = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _price.dispose();
    _totalRooms.dispose();
    _capacity.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Room Type'), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Label(text: 'Room Type', fontSize: 15),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: _type,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              items: const [
                DropdownMenuItem(value: 'Single Room', child: Text('Single Room')),
                DropdownMenuItem(value: 'Double Room', child: Text('Double Room')),
                DropdownMenuItem(value: 'Shared Room', child: Text('Shared Room')),
              ],
              onChanged: (value) {
                if (value != null) setState(() => _type = value);
              },
            ),
            const SizedBox(height: 16),
            const Label(text: 'Price (GH₵)', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(
              hint: 'e.g. 1200',
              controller: _price,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            const Label(text: 'Total Rooms', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(
              hint: 'e.g. 12',
              controller: _totalRooms,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            const Label(text: 'Capacity', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(hint: 'e.g. 1 person', controller: _capacity),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            AppButton(
              text: 'Save',
              Bold: true,
              onPressed: () {
                final price = double.tryParse(_price.text);
                final total = int.tryParse(_totalRooms.text);
                if (price == null || price <= 0 || total == null || total <= 0) {
                  setState(() => _error =
                      'Enter a valid price and total number of rooms.');
                  return;
                }
                Navigator.pop(
                  context,
                  RoomType(name: _type, price: price, totalRooms: total),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
