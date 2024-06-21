import 'package:application/auth/model/payment_model.dart';
import 'package:application/repository/payment_repository/payment_repository.dart';
import 'package:application/pages/tranformer_interface/notification_transformer.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class PaymentController extends GetxController {
  final phone = TextEditingController();
  final desphone = TextEditingController();
  final amount = TextEditingController();
  final selectedPayment = TextEditingController();
  final payRepo = Get.put(PaymentRepository());

  // @override
  // void dispose() {
  //   phone.dispose();
  //   desphone.dispose();
  //   amount.dispose();
  //   super.dispose();
  // }

  Future<void> createPayment(PaymentModel money) async {
    try {
      await payRepo.createPayment(money);
      //Get.to(() => const NotificationTransformer());
    } catch (e) {
      Get.snackbar("Erreur", e.toString(),
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
    }
  }
}
