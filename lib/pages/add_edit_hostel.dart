import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../widgets/Button.dart';
import '../widgets/textFormField.dart';

class AddEditHostelPage extends StatefulWidget {
  const AddEditHostelPage({super.key});

  @override
  State<AddEditHostelPage> createState() => _AddEditHostelPageState();
}

class _AddEditHostelPageState extends State<AddEditHostelPage> {
  final _name = TextEditingController(text: 'Sunrise Hostel');
  final _location = TextEditingController(text: 'Accra, Ghana');
  final _description = TextEditingController(
      text: 'A modern and secure hostel near the university.');
  final _contact = TextEditingController(text: '+233 20 123 4567');
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _location.dispose();
    _description.dispose();
    _contact.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Hostel'), backgroundColor: Light),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Label(text: 'Hostel Name', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(hint: 'Enter hostel name', controller: _name),
            const SizedBox(height: 16),
            const Label(text: 'Location', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(hint: 'City, Ghana', controller: _location),
            const SizedBox(height: 16),
            const Label(text: 'Description', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(
                hint: 'Enter description', controller: _description, maxLines: 3),
            const SizedBox(height: 16),
            const Label(text: 'Contact Phone', fontSize: 15),
            const SizedBox(height: 8),
            AppTextField(
              hint: '+233 000 000 000',
              controller: _contact,
              keyboardType: TextInputType.phone,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 24),
            AppButton(
              text: 'Save Changes',
              Bold: true,
              onPressed: () {
                if (_name.text.trim().isEmpty ||
                    _location.text.trim().isEmpty) {
                  setState(
                      () => _error = 'Hostel name and location are required.');
                  return;
                }
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Hostel saved.')),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
