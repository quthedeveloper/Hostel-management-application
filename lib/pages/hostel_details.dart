import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/Button.dart';
import '../widgets/hostel_image.dart';
import 'booking_select_room.dart';

class HostelDetailsPage extends StatelessWidget {
  final Hostel hostel;

  const HostelDetailsPage({super.key, required this.hostel});

  @override
  Widget build(BuildContext context) {
    final amenities = <(IconData, String)>[
      (Icons.wifi, 'Wi-Fi'),
      (Icons.security, 'Security'),
      (Icons.local_laundry_service, 'Laundry'),
      (Icons.local_parking, 'Parking'),
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  const AspectRatio(aspectRatio: 16 / 9, child: HostelImage(radius: 16)),
                  Positioned(
                    top: 12,
                    left: 12,
                    child: InkWell(
                      onTap: () => Navigator.of(context).maybePop(),
                      customBorder: const CircleBorder(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Icon(Icons.arrow_back_ios_new_rounded,
                            size: 16, color: Dark),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(hostel.name,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: Primary),
                  Text(' ${hostel.location}', style: TextStyle(color: Gray)),
                  const SizedBox(width: 14),
                  const Icon(Icons.star, size: 16, color: Colors.amber),
                  Text(' ${hostel.rating} (${hostel.reviews})'),
                  const Spacer(),
                  Text(
                    'GH₵ ${hostel.price.toStringAsFixed(0)}/month',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Primary),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  for (final (icon, label) in amenities)
                    Column(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.tint,
                          child: Icon(icon, color: Primary),
                        ),
                        const SizedBox(height: 6),
                        Text(label, style: const TextStyle(fontSize: 12)),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 24),
              const Label(text: 'Features & Facilities', fontSize: 16),
              const SizedBox(height: 10),
              for (final feature in const [
                'Free Wi-Fi in all rooms',
                '24-hour security & CCTV',
                'Laundry service',
                'Parking space',
                'Study room',
                'Constant water supply',
                'Backup generator',
                'Furnished rooms with wardrobe & desk',
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, size: 18, color: Primary),
                      const SizedBox(width: 10),
                      Expanded(child: Text(feature)),
                    ],
                  ),
                ),
              const SizedBox(height: 16),
              const Label(text: 'About this Hostel', fontSize: 16),
              const SizedBox(height: 8),
              Text(hostel.about, style: TextStyle(color: Gray)),
              const SizedBox(height: 32),
              AppButton(
                text: 'Book Now',
                Bold: true,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingSelectRoomPage(hostel: hostel),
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
