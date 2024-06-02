import 'package:firebase_auth/firebase_auth.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  final RxBool hidePassword = true.obs;
  final email = TextEditingController();
  final password = TextEditingController();

  // Méthode pour vider les champs de texte
  void clearFields() {
    email.clear();
    password.clear();
  }

  // sign up methode
  void logUserin(String email, String password) {
    AuthentificationRepository.instance.loginWithEmailAndPassword(email, password);

  }
}