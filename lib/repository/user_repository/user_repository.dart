import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../auth/model/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final _db = FirebaseFirestore.instance;

  // store user in FireStore
  createUser(UserModel user) async {
    await _db
        .collection("Users")
        .add(user.toJson())
        .whenComplete(
          () => Get.snackbar("Success", "Votre compte à étè créer.",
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

  // Vérifier si l'email existe déjà
  Future<bool> emailExists(String email) async {
    final snapshot =
        await _db.collection("Users").where("Email", isEqualTo: email).get();
    return snapshot.docs.isNotEmpty;
  }

  ///Fetch all users or user details
  // Fetch user details by email
  Future<UserModel?> getUserDetails(String email) async {
    final snapshot =
        await _db.collection("Users").where("Email", isEqualTo: email).get();
    if (snapshot.docs.isNotEmpty) {
      final userData = UserModel.fromSnapshot(snapshot.docs.first);
      return userData;
    } else {
      return null;
    }
  }

  // Function to retrieve data of users
  Future<List<UserModel>> allUser() async {
    final snapshot = await _db.collection("Users").get();
    final userData =
        snapshot.docs.map((e) => UserModel.fromSnapshot(e)).toList();
    return userData;
  }

// Function to retrieve data of particular users using their sectors
  Future<List<UserModel>> getUsersBySector(String sector) async {
    final snapshot =
        await _db.collection("Users").where("Secteur", isEqualTo: sector).get();
    final userData =
        snapshot.docs.map((e) => UserModel.fromSnapshot(e)).toList();
    return userData;
  }

  // Update user informations
  Future<void> updateUserRecord(UserModel user) async {
    await _db
        .collection("Users")
        .doc(user.id)
        .update(user.toJson())
        .whenComplete(() => Get.snackbar(
            "Success", "Votre profil a été mis à jour.",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withValues(alpha: 0.1),
            colorText: Colors.green))
        .catchError((error, stackTrace) {
      Get.snackbar("Erreur", "Échec de la mise à jour du profil.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
          colorText: Colors.red);
      debugPrint(error.toString());
    });
  }
}
