import 'package:application/pages/dashboard.dart';
import 'package:application/pages/map_page.dart';
import 'package:application/pages/notification.dart';
import 'package:application/pages/profile.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavigationBarView extends StatefulWidget {
  const NavigationBarView({super.key});

  @override
  State<NavigationBarView> createState() => _NavigationBarViewState();
}

class _NavigationBarViewState extends State<NavigationBarView> {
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
                color: control.selectedIndex.value == 0
                    ? const Color(0xFF81C784)
                    : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.notification_important_rounded,
                color: control.selectedIndex.value == 1
                    ? const Color(0xFF81C784)
                    : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.location_pin,
                color: control.selectedIndex.value == 2
                    ? const Color(0xFF81C784)
                    : Colors.grey,
              ),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.person_rounded,
                color: control.selectedIndex.value == 3
                    ? const Color(0xFF81C784)
                    : Colors.grey,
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
    const Dashboard(), // Example for Dashboard page
    const NotificationPage(), // Example for Notification page
    const MapPage(), // Example for Location page
    const Profile(),
  ];
}
