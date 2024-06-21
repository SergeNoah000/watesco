import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/model/collecte_model.dart';
import 'package:application/auth/model/recycle_model.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/collect_repository/collecte_repository.dart';
import 'package:application/repository/recycle_repository/recycle_repository.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificaController extends GetxController {
  static NotificaController get instance => Get.find();

  final categories = <Map<String, dynamic>>[].obs;
  final userCategories = <Map<String, dynamic>>[].obs;

  final _collectRepo = Get.put(CollectRepository());
  final _recycleRepo = Get.put(RecycleRepository());
  final _userRepo = Get.put(UserRepository());
  final _authRepo = Get.put(AuthentificationRepository());

  final allRecycles = <RecycleModel>[].obs;
  final selectedCategory = ''.obs;
  final filteredRecycles = <RecycleModel>[].obs;

  final allUserRecycles = <RecycleModel>[].obs;
  final selectedUserCategory = ''.obs;
  final filteredUserRecycles = <RecycleModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchRecycles();
    fetchUserRecycles();
  }

  // Afficher les demande de collecte de déchets dans la zone du collecteur
  Future<List<CollectModel>> getAllDemand() async {
        return await _collectRepo.allDirt();
  }


  // Future<List<CollectModel>> getAllDemand() async {
  //   final email = _authRepo.firebaseUser.value?.email;
  //   if (email != null) {
  //     final user = await _userRepo.getUserDetails(email);
  //     if (user != null && user.address != null) {
  //       final address = user.address!;
  //       return await _collectRepo.allDirt(address: address);
  //     }
  //   }
  //   return [];
  // }

  // Fonction pour pouvoir accepter les demandes de collect de déchet
  Future<void> acceptDemand(CollectModel model) async {
    await _collectRepo.acceptDemand(model);
    model.isAccepted = true;
    update();
  }

  // Fonction pour pouvoir afficher les demande des clients en fonction des emails
  Future<List<CollectModel>> getAllCommand() async {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      final dirtDetails = await _collectRepo.getDirtDetails(email);
      return dirtDetails?.whereType<CollectModel>().toList() ?? [];
    }
    return [];
  }

  Future<void> fetchRecycles() async {
    final recycles = await _recycleRepo.allDirt();
    allRecycles.assignAll(recycles);
    filterRecyclesByCategory(selectedCategory.value);
  }

  // Filtre les données de recyclage par catégorie
  void filterRecyclesByCategory(String category) async {
    isLoading.value = true;
    selectedCategory.value = category;

    final allRecycles = await _recycleRepo.allDirt();

    filteredRecycles.value = allRecycles.where((recycle) {
      return recycle.categories.any((cat) => cat['categoryName'] == category);
    }).toList();

    isLoading.value = false;
  }

  Future<void> fetchUserRecycles() async {
    final userEmail = _authRepo.firebaseUser.value?.email;
    if (userEmail != null) {
      final userRecycles = await _recycleRepo.getDirtDetails(userEmail);
      final nonNullRecycles = userRecycles.whereType<RecycleModel>().toList();
      allUserRecycles.assignAll(nonNullRecycles);
      filterUserRecyclesByCategory(selectedUserCategory.value);
    }
  }
// Filtre  les données de recyclage par category et en fonction de l'email de l'utilisateur
  void filterUserRecyclesByCategory(String category) {
    isLoading.value = true;
    selectedUserCategory.value = category;
    if (category.isEmpty) {
      filteredUserRecycles.assignAll(allUserRecycles);
    } else {
      filteredUserRecycles.assignAll(
          allUserRecycles.where((recycle) => recycle.categories.any((cat) => cat['categoryName'] == category)).toList()
      );
    }
    isLoading.value = false;
  }

  Future<void> validateCategory(RecycleModel recycle, String categoryName) async {
    final index = recycle.categories.indexWhere((cat) => cat['categoryName'] == categoryName);
    if (index != -1 && !(recycle.categories[index]['isValidated'] ?? false)) {
      recycle.categories[index]['isValidated'] = true;
      await _recycleRepo.updateRecycle(recycle); // Mettre à jour la base de données Firestore
      update();
    }
  }
}