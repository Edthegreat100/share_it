import 'package:flutter/material.dart';
import 'package:share_it/controllers/device_controller.dart';
import 'package:share_it/controllers/reservation_controller.dart';
import 'package:share_it/screens/explore_screen.dart';
import 'package:share_it/screens/my_devices_screen.dart';
import 'package:share_it/screens/profile_screen.dart';
import 'package:share_it/screens/reservations_screen.dart';
import 'package:share_it/theme/app_colors.dart';

class MainShell extends StatefulWidget {
  final DeviceController devices;
  final ReservationController reservations;

  const MainShell({
    super.key,
    required this.devices,
    required this.reservations,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  static const titles = ['Explorar', 'Os meus aparelhos', 'Reservas', 'Perfil'];

  BottomNavigationBarItem navItem(IconData icon, String label) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.primaryLight,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(icon),
      ),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      ExploreScreen(devices: widget.devices, reservations: widget.reservations),
      MyDevicesScreen(
        devices: widget.devices,
        reservations: widget.reservations,
      ),
      ReservationsScreen(reservations: widget.reservations),
      const ProfileScreen(),
    ];

    return Scaffold(
      appBar: currentIndex == 0
          ? null
          : AppBar(
              title: Text(titles[currentIndex]),
              automaticallyImplyLeading: false,
            ),
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (newIndex) {
          setState(() => currentIndex = newIndex);
        },
        items: [
          navItem(Icons.map_outlined, 'Explorar'),
          navItem(Icons.desktop_windows_outlined, 'Aparelhos'),
          navItem(Icons.calendar_today_outlined, 'Reservas'),
          navItem(Icons.person_outline, 'Perfil'),
        ],
      ),
    );
  }
}
