import 'package:application/pages/map_page.dart';
import 'package:application/pages/profile.dart';
import 'package:application/pages/tranformer_interface/dashborad_transformer.dart';
import 'package:application/pages/tranformer_interface/notification_transformer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  final NavigationController control = Get.put(NavigationController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
            () => BottomNavigationBar(
          currentIndex: control.selectedIndex.value,
          onTap: (index) => control.selectedIndex.value = index,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          backgroundColor: Colors.white,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          items: [
            BottomNavigationBarItem(
              icon: Icon(
                Icons.home_rounded,
                color: control.selectedIndex.value == 0 ? Colors.green : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.notification_important_rounded,
                color: control.selectedIndex.value == 1 ? Colors.green : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.location_pin,
                color: control.selectedIndex.value == 2 ? Colors.green : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person_rounded,
                color: control.selectedIndex.value == 3 ? Colors.green : Colors.grey,
              ),
              label: '',
            ),
          ],
        ),
      ),
      body: Obx(() => control.screens[control.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;

  final screens = [
    const DashboardTransformer(), // Example for Dashboard page
    const NotificationTransformer(), // Example for Notification page
    const MapPage(), // Example for Location page
    const Profile(),
  ];
}
