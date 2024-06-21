import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/auth/controller/login_controller.dart';
import 'package:application/auth/controller/signup_controller.dart';
import 'package:application/pages/admin/dashboard_admin.dart';
import 'package:application/pages/collector_interfaces/Bar.dart';
import 'package:application/pages/splash_screen.dart';
import 'package:application/pages/tranformer_interface/nav_bar.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:application/pages/dashboard.dart';
import 'package:application/pages/inscription.dart';
import 'package:application/pages/login_page.dart';
import 'package:application/pages/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthentificationRepository extends GetxController {
  static AuthentificationRepository get instance => Get.find();

  // Variables
  final _auth = FirebaseAuth.instance;
  late final Rx<User?> firebaseUser;
  final _userRepo = Get.put(UserRepository());

  @override
  void onReady() {
    firebaseUser = Rx<User?>(_auth.currentUser);
    firebaseUser.bindStream(_auth.userChanges());
    ever(firebaseUser, _setInitialScreen);
  }

   Future<void> _setInitialScreen(User? user) async {
     if (user == null) {
       Get.offAll(() => const SplashScreen());
     } else {
       final userDetails = await _userRepo.getUserDetails(user.email!);
       if (userDetails != null) {
         _openPageBasedOnSector(userDetails.sector ?? '');
       } else {
         Get.offAll(() => const Inscription());
       }
     }
  }

  Future<void> createUserWithEmailAndPassword(String email, String password) async {
    try {
      await _auth.createUserWithEmailAndPassword(email: email, password: password);
      final userDetails = await _userRepo.getUserDetails(email);
      if (userDetails != null) {
        _openPageBasedOnSector(userDetails.sector ?? '');
      } else {
        Get.to(() => const LoginPage());
      }
      Get.snackbar("Success", "Votre compte à été créé.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Erreur", "Compte déjà existant",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print('Inscription échouée');
    } catch (_) {
      print('Exception inconnue lors de l\'inscription');
    }
  }

  Future<void> loginWithEmailAndPassword(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      final userDetails = await _userRepo.getUserDetails(email);
      if (userDetails != null) {
        final collectController = Get.find<CollectController>();
        collectController.address = userDetails.address;
        collectController.getUserData();
        _openPageBasedOnSector(userDetails.sector ?? '');
      } else {
        Get.offAll(() => const LoginPage());
      }
      Get.snackbar("Success", "Connexion réussie",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withOpacity(0.1),
          colorText: Colors.green);
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Erreur", "Connexion échouée",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print('Connexion échouée');
    } catch (error) {
      Get.snackbar("Erreur", "Une erreur inattendue s'est produite",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withOpacity(0.1),
          colorText: Colors.red);
      print('Erreur inattendue: $error');
    }
  }

  Future<void> logout() async {
    CollectController.instance.address = null;
    await _auth.signOut();

    // Réinitialiser les champs de texte
    LoginController.instance.clearFields();
    SignupController.instance.clearFields();
  }

  // Fonction pour ouvrir la page en fonction du secteur
  void _openPageBasedOnSector(String sector) {
    switch (sector) {
      case 'Menage':
        Get.offAll(() => const NavigationBarView());
        break;
      case 'Entreprise':
        Get.offAll(() => const NavigationBarView());
        break;
      case 'Collecteur':
        Get.offAll(() => const BarCollector());
        break;
      case 'Transformateur':
        Get.offAll(() => const NavBar());
        break;
      case 'admin':
        Get.offAll(() => const DashboardAdmin());
        break;
      default:
        Get.offAll(() => const LoginPage());
    }
  }
}
