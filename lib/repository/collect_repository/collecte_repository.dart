import 'package:application/auth/model/collecte_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CollectRepository extends GetxController {
  static CollectRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  createCollect(CollectModel dirt) async {
    await _db
        .collection("Collect")
        .add(dirt.toJson())
        .whenComplete(
          () => Get.snackbar("Success", "Votre precollecter à étè enregistre",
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

  Future<List<CollectModel>> allDirt() async {
    final snapshot = await _db.collection("Collect").get();
    final userData =
        snapshot.docs.map((e) => CollectModel.fromSnapshot(e)).toList();
    return userData;
  }

  // Future<List<CollectModel>> allDirt({required String address}) async {
  //   final snapshot = await _db.collection("Collect").where("Address", isEqualTo: address).get();
  //   final userData = snapshot.docs.map((e) => CollectModel.fromSnapshot(e)).toList();
  //   return userData;
  // }

  // Future<List<CollectModel>> allDirt(String address) async {
  //   final snapshot = await _db.collection("Collect").where("Address", isEqualTo: address).get();
  //   if (snapshot.docs.isNotEmpty) {
  //     final userData = snapshot.docs.map((e) => CollectModel.fromSnapshot(e))
  //         .toList();
  //     return userData;
  //   }else {
  //     return [];
  //   }
  // }

  Future<void> acceptDemand(CollectModel model) async {
    await _db.collection("Collect").doc(model.id).update({"Validation": true});
  }

  // Fetch user details by email
  Future<List<CollectModel?>> getDirtDetails(String email) async {
    final snapshot =
        await _db.collection("Collect").where("Email", isEqualTo: email).get();
    if (snapshot.docs.isNotEmpty) {
      final userData =
          snapshot.docs.map((e) => CollectModel.fromSnapshot(e)).toList();
      return userData;
    } else {
      return [];
    }
  }

  //collecte des informations des déchet collecter
  Future<List<CollectModel>> fetchAcceptedCollects() async {
    try {
      final snapshot = await _db
          .collection("Collect")
          .where("Validation", isEqualTo: true)
          .get();
      debugPrint("Fetched ${snapshot.docs.length} accepted collects");
      return snapshot.docs
          .map((doc) => CollectModel.fromSnapshot(doc))
          .toList();
    } catch (e) {
      debugPrint('Error fetching accepted collects: $e');
      return [];
    }
  }
}
