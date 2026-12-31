import 'package:flutter/material.dart';

import '../widgets/app_bottom_nav.dart';
import 'browse_hostels.dart';

// Student hostel list: same list as public browse, with student bottom nav.
class HostelListPage extends StatelessWidget {
  const HostelListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: BrowseHostelsPage(),
      bottomNavigationBar: AppBottomNav(currentIndex: 1),
    );
  }
}
