import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/model/recycle_model.dart';
import 'package:application/pages/tranformer_interface/payement_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MapPage extends StatefulWidget {
  const MapPage({Key? key}) : super(key: key);

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final controller = Get.put(NotificaController());
  final controll = Get.put(RecycleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Center(
          child: Text(
            "Map",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
        ),
      ),

    );
  }

}
