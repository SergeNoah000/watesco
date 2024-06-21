import 'package:firebase_auth/firebase_auth.dart';
import 'package:application/pages/login_page.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:application/auth/model/user_model.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  final RxBool hidePassword = true.obs;
  final name = TextEditingController();
  final surname = TextEditingController();
  final email = TextEditingController();
  final address = TextEditingController();
  final RxString sector = ''.obs;
  final password = TextEditingController();
  final phone = TextEditingController();
  RxList<UserModel> usersBySector = RxList<UserModel>();


  final userRepo = Get.put(UserRepository());
  final _authRepo = Get.put(AuthentificationRepository());

  // Méthode pour vider les champs de texte
  void clearFields() {
    name.clear();
    surname.clear();
    email.clear();
    address.clear();
    sector.value = '';
    password.clear();
    phone.clear();
  }

  // sign up methode
  Future<void> createUser(UserModel user) async {
    String emailValue = email.text;
    String passwordValue = password.text;


    // Vérifier si l'email existe déjà
    bool emailExists = await userRepo.emailExists(emailValue);

    if (emailExists) {
      Get.snackbar("Erreur", "L'address email est déjà utiliser",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
      return;
    }

    await userRepo.createUser(user);
    signUserUp(emailValue, passwordValue);

    // Redirection
    Get.to(() => const LoginPage());
  }

  // create user methode
  void signUserUp(String email, String password) {
    String? error = AuthentificationRepository.instance.createUserWithEmailAndPassword(email, password) as String?;
    if (error != null) {
      Get.showSnackbar(GetSnackBar(message: error.toString(),));
    }
  }

  // function to retrieve information's of collecteur
  Future<List<UserModel>> fetchUsersBySector(String sector) async {
    try {
      final users = await userRepo.getUsersBySector(sector);
      return users;
    } catch (e) {
      Get.snackbar("Erreur", "Impossible de récupérer les utilisateurs.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      return [];
    }
  }
}
