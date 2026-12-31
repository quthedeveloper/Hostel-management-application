import 'package:flutter/material.dart';

import '../helpers/colors.dart';
import '../helpers/hostel_data.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/Button.dart';
import 'add_edit_room.dart';

class RoomManagementPage extends StatefulWidget {
  const RoomManagementPage({super.key});

  @override
  State<RoomManagementPage> createState() => _RoomManagementPageState();
}

class _RoomManagementPageState extends State<RoomManagementPage> {
  final _rooms = sampleRooms();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const AppBottomNav(currentIndex: 2, manager: true),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Room Management',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: _rooms.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final room = _rooms[index];
                    return Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: AppColors.line),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(room.name,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold)),
                                Text(
                                  'GH₵ ${room.price.toStringAsFixed(0)} • ${room.totalRooms} rooms',
                                  style: TextStyle(color: Gray, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          Switch(
                            value: room.available,
                            activeColor: Colors.green,
                            onChanged: (value) =>
                                setState(() => room.available = value),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              AppButton(
                text: '+  Add Room Type',
                Bold: true,
                onPressed: () async {
                  final room = await Navigator.push<RoomType>(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AddEditRoomPage()),
                  );
                  if (room != null) setState(() => _rooms.add(room));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
