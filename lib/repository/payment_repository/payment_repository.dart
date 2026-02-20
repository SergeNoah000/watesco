import 'package:application/auth/model/payment_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentRepository extends GetxController {
  static PaymentRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  createPayment(PaymentModel money) async {
    await _db
        .collection("Payment")
        .add(money.toJson())
        .whenComplete(
          () => Get.snackbar("Success", "Paiement Enregistre",
              snackPosition: SnackPosition.BOTTOM,
              backgroundColor: Colors.green.withValues(alpha: 0.1),
              colorText: Colors.green),
        )
        .catchError((error, stackTrace) {
      Get.snackbar("Erreur", "Recommencer",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
          colorText: Colors.red);
      throw error;
    });
  }

  Future<bool> makePayment(String recycleId, Map<String, dynamic> category,
      String paymentMethod) async {
    try {
      // Simulate payment processing logic
      await Future.delayed(const Duration(
          seconds: 2)); // Simulate a delay for payment processing

      // Update the category isValidated status in Firestore
      await _db.collection('Recyclage').doc(recycleId).update({
        'categories': FieldValue.arrayRemove([category]),
      });

      category['isValidated'] = true;

      await _db.collection('Recyclage').doc(recycleId).update({
        'categories': FieldValue.arrayUnion([category]),
      });

      return true;
    } catch (e) {
      debugPrint('Payment failed: $e');
      return false;
    }
  }
}
