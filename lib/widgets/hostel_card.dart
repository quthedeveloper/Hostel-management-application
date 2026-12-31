import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import 'hostel_image.dart';

// Hostel card like the design: photo left, details right.
// Replaces the copy-pasted cards in student_dashboard.dart.
class HostelCard extends StatelessWidget {
  final Hostel hostel;
  final VoidCallback onTap;

  const HostelCard({super.key, required this.hostel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            // const HostelImage(width: 96, height: 96),
            ClipRRect(borderRadius: BorderRadius.circular(10),
                    child: Image.asset('assets/images/af94dc9f1348574d0539f1169a825953.jpg', width: 83,height: 83,)),
                    
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hostel.name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 14, color: Primary),
                      const SizedBox(width: 2),
                      Text(hostel.location,
                          style: TextStyle(color: Gray, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      Text(' ${hostel.rating} (${hostel.reviews})',
                          style: const TextStyle(fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'GH₵ ${hostel.price.toStringAsFixed(0)}/month',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Confirmed' || 'Verified' => Colors.green,
      'Pending' => Colors.orange,
      'Declined' || 'Rejected' => Colors.red,
      _ => Colors.blueGrey,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
