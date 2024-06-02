import 'package:application/pages/collector_interfaces/dashboard_collector.dart';
import 'package:application/pages/collector_interfaces/notification_controller.dart';
import 'package:application/pages/map_page.dart';
import 'package:application/pages/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BarCollector extends StatefulWidget {
  const BarCollector({super.key});

  @override
  State<BarCollector> createState() => _BarCollectorState();
}

class _BarCollectorState extends State<BarCollector> {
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
    const DashboardCollector(), // Example for Dashboard page
    const NotificationCollector(), // Example for Notification page
    const MapPage(), // Example for Location page
    const Profile(),
  ];
}
