import 'package:application/auth/model/user_model.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  final RxBool hidePassword = true.obs;
  final _authRepo = Get.put(AuthentificationRepository());
  final _userRepo = Get.put(UserRepository());


  /// Get User Email and pass to userRepository to fetch user record.
  // Fetch user data
  getUserData() {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      return _userRepo.getUserDetails(email);
    } else {
      Get.snackbar("Error", "Login to continue");
    }
  }

  // update informations
    updateRecord(UserModel user) async {
    await _userRepo.updateUserRecord(user);
    }
}