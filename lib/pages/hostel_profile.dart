import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/Button.dart';
import '../widgets/hostel_image.dart';

class HostelProfilePage extends StatelessWidget {
  const HostelProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final hostel = sampleHostels.first;

    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 1, manager: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Hostel Profile',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              const AspectRatio(aspectRatio: 16 / 9, child: HostelImage(radius: 16)),
              const SizedBox(height: 20),
              Text(hostel.name,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _info(Icons.location_on, hostel.location),
              _info(Icons.phone, '+233 24 123 4567'),
              _info(Icons.star, '${hostel.rating} (${hostel.reviews} reviews)'),
              const SizedBox(height: 12),
              const Label(text: 'Description', fontSize: 15),
              const SizedBox(height: 6),
              Text(hostel.about, style: TextStyle(color: Gray)),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'Edit',
                      Bold: true,
                      onPressed: () =>
                          Navigator.pushNamed(context, '/edit_hostel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(50)),
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text(
                                'Photo upload comes with Firebase Storage.')),
                      ),
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: const Text('Update Photos'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _info(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Primary),
          const SizedBox(width: 8),
          Text(text),
        ],
      ),
    );
  }
}
