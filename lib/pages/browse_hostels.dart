import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/hostel_card.dart';
import '../widgets/textFormField.dart';
import 'hostel_details.dart';

// Public browse page (no login) + student hostel list share this body.
class BrowseHostelsPage extends StatefulWidget {
  const BrowseHostelsPage({super.key});

  @override
  State<BrowseHostelsPage> createState() => _BrowseHostelsPageState();
}

class _BrowseHostelsPageState extends State<BrowseHostelsPage> {
  String _search = '';
  String _filter = 'All';

  List<Hostel> get _visible => sampleHostels.where((h) {
        final matchesSearch =
            h.name.toLowerCase().contains(_search.toLowerCase()) ||
                h.location.toLowerCase().contains(_search.toLowerCase());
        final matchesFilter = _filter == 'All' || h.gender == _filter;
        return matchesSearch && matchesFilter;
      }).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Browse Hostels',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              AppTextField(
                hint: 'Search hostels...',
                prefixIcon: Icons.search,
                onChanged: (value) => setState(() => _search = value),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                children: [
                  for (final filter in ['All', 'Female', 'Male', 'Mixed'])
                    ChoiceChip(
                      label: Text(filter),
                      selected: _filter == filter,
                      selectedColor: Primary,
                      labelStyle: TextStyle(
                        color: _filter == filter ? Colors.white : Dark,
                      ),
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _visible.isEmpty
                    ? const Center(child: Text('No hostels match your search.'))
                    : ListView.separated(
                        itemCount: _visible.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          final hostel = _visible[index];
                          return HostelCard(
                            hostel: hostel,
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HostelDetailsPage(hostel: hostel),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
