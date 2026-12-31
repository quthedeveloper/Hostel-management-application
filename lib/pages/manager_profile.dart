import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../widgets/app_bottom_nav.dart';

class ManagerProfilePage extends StatelessWidget {
  const ManagerProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 4, manager: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('My Profile',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 44,
                      backgroundColor: Dark,
                      child: const Icon(Icons.person,
                          color: Colors.white, size: 48),
                    ),
                    const SizedBox(height: 14),
                    const Text('Sarah Johnson',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('manager@residence.com',
                        style: TextStyle(color: Gray)),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              _item(context, Icons.person_outline, 'Personal Information'),
              _item(context, Icons.apartment_outlined, 'Hostel Details',
                  route: '/hostel_profile'),
              _item(context, Icons.payments_outlined, 'Payment Verification',
                  route: '/payment_verification'),
              _item(context, Icons.notifications_outlined, 'Notifications',
                  route: '/notifications'),
              _item(context, Icons.settings_outlined, 'Settings'),
              _item(context, Icons.help_outline, 'Help & Support'),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  minimumSize: const Size.fromHeight(50),
                ),
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context, '/', (route) => false),
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(BuildContext context, IconData icon, String title,
      {String? route}) {
    return ListTile(
      leading: Icon(icon, color: Primary),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        if (route != null) {
          Navigator.pushNamed(context, route);
        } else {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('$title coming soon.')));
        }
      },
    );
  }
}
