import 'package:application/auth/model/recycle_model.dart';
import 'package:application/pages/recycle_page.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/recycle_repository/recycle_repository.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecycleController extends GetxController {
  static RecycleController get instance => Get.find();

  final categories = <Map<String, dynamic>>[].obs;
  final TextEditingController date = TextEditingController();
  final TextEditingController time = TextEditingController();
  String? address;
  String? emails;
  String? phone;
  RxBool isAccepted = false.obs;

  final _recycleRepo = Get.put(RecycleRepository());
  final _authRepo = Get.put(AuthentificationRepository());
  final _userRepo = Get.put(UserRepository());

  @override
  void onInit() {
    super.onInit();
    // Charge les données de l'utilisateur lors de l'initialisation du contrôleur
    getUserData();
  }

  // Charge les données de l'utilisateur (adresse)
  Future<void> getUserData() async {
    await _loadUserAddress();
  }

  // Récupère l'adresse de l'utilisateur depuis Firestore
  Future<void> _loadUserAddress() async {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      final user = await _userRepo.getUserDetails(email);
      address = user?.address;
      emails = user?.email;
      phone = user?.phone;
    } else {
      Get.snackbar("Erreur", "Connectez-vous pour continuer");
    }
  }

  // Ajoute une catégorie avec les détails spécifiés
  void addCategory(String categoryName, double kilos) {
    double pricePerKilo = 50 * kilos;
    categories.add({
      'categoryName': categoryName,
      'pricePerKilo': pricePerKilo,
      'kilos': kilos,
      'isValidated': false,
    });
  }


  // Calcule le prix total en fonction des catégories sélectionnées
  double getTotalIncome() {
    return categories.fold(0.0, (sum, item) => sum + item['pricePerKilo'] * item['kilos']);
  }

  // Crée une nouvelle pré-collecte avec les données spécifiées
  Future<void> createRecycle(RecycleModel dirt) async {
    // Assurez-vous que l'adresse de l'utilisateur est mise à jour
    await _loadUserAddress();
    dirt.address = address;
    dirt.emails = emails;
    dirt.phone = phone;
    dirt.totalIncome = getTotalIncome(); // Met à jour le prix total
    await _recycleRepo.createRecycle(dirt);
    // Redirection
    Get.to(() => const RecyclagePage());
  }



}
