import 'package:application/auth/model/recycle_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecycleRepository {
  final _db = FirebaseFirestore.instance;

  Future<void> createRecycle(RecycleModel dirt) async {
    await _db.collection("Recyclage").add(dirt.toJson()).then(
          (value) {
        Get.snackbar("Success", "Votre précollecte a été enregistrée",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withOpacity(0.1),
            colorText: Colors.green);
      },
    ).catchError((error) {
      Get.snackbar("Erreur", "Réessayez",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print(error.toString());
    });
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _db.collection('Recyclage').get();
      final List<Map<String, dynamic>> categories = snapshot.docs
          .map((doc) => doc.data())
          .toList();
      return categories;
    } catch (e) {
      throw Exception("Erreur lors de la récupération des catégories: $e");
    }
  }

  Future<List<RecycleModel>> allDirt() async {
    final snapshot = await _db.collection("Recyclage").get();
    if (snapshot.docs.isNotEmpty) {
      final userData = snapshot.docs.map((e) => RecycleModel.fromSnapshot(e)).toList();
      return userData;
    } else {
      return [];
    }
  }

  Future<void> acceptProposition(RecycleModel proposition) async {
    await _db.collection("Recyclage").doc(proposition.id).update({"Validation": true});
  }

  Future<List<RecycleModel?>> getDirtDetails(String email) async {
    final snapshot = await _db
        .collection("Recyclage")
        .where("Email", isEqualTo: email)
        .get();
    if (snapshot.docs.isNotEmpty) {
      final userData = snapshot.docs.map((e) => RecycleModel.fromSnapshot(e)).toList();
      return userData;
    } else {
      return [];
    }
  }

  Future<void> updateRecycle(RecycleModel recycle) async {
    await _db.collection("Recyclage").doc(recycle.id).update({"isValidated": true});
  }

  Future<List<Map<String, dynamic>>> getUserRecycleCategories(String userEmail) async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot = await _db
          .collection('Recyclage')
          .where("Email", isEqualTo: userEmail)
          .get();
      final List<Map<String, dynamic>> categories = snapshot.docs
          .map((doc) => doc.data())
          .map((data) => data['Categories'])
          .expand((categories) => categories)
          .toList()
          .cast<Map<String, dynamic>>(); // Cast de la liste à List<Map<String, dynamic>>
      return categories;
    } catch (e) {
      throw Exception("Erreur lors de la récupération des catégories: $e");
    }
  }



}
