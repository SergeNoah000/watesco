import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/auth/model/collecte_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BonusPage extends StatelessWidget {
  BonusPage({super.key});

  final controller = Get.put(NotificaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: Center(
          child: Text(
            "Precollecte Valider",
            style: Theme.of(context).textTheme.headline4!.copyWith(color: Colors.white),
          ),
        ),
      ),

    );
  }
}
