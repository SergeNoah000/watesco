import 'package:application/auth/model/collecte_model.dart';
import 'package:application/pages/collecte_page.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/collect_repository/collecte_repository.dart';
import 'package:application/repository/user_repository/user_repository.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CollectController extends GetxController {
  static CollectController get instance => Get.find();

  final date = TextEditingController();
  final time = TextEditingController();
  final plastic = TextEditingController();
  final glass = TextEditingController();
  final metal = TextEditingController();
  final organic = TextEditingController();
  final paper = TextEditingController();
  String? address;
  String? emails;
  RxBool? isAccepted;
  String? phone;

  final collectRepo = Get.put(CollectRepository());
  final _authRepo = Get.put(AuthentificationRepository());
  final _userRepo = Get.put(UserRepository());

  @override
  void onInit() {
    super.onInit();
    // Écoute les changements d'état de connexion
    // Charge les données utilisateur lors de la connexion
    _loadUserAddress();
  }

  // Fetch user address from Firestore
  Future<void> _loadUserAddress() async {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      final user = await _userRepo.getUserDetails(email);
      address = user?.address;
      emails = user?.email;
      phone = user?.phone;
    } else {
      Get.snackbar("Error", "Login to continue");
    }
  }

  // Method to clear user data
  void clearUserData() {
    address = null;
    emails = null;
    phone = null;
    date.clear();
    time.clear();
    plastic.clear();
    glass.clear();
    metal.clear();
    organic.clear();
    paper.clear();
  }

  /// Get User Email to UserRepository to fetch user data
  // Fetch user data
  Future<void> getUserData() async {
    await _loadUserAddress();
  }

  // sign up methode
  Future<void> createCollect(CollectModel dirt) async {
    // Assurez-vous que l'adresse de l'utilisateur est assignée à la collecte
    //await _loadUserAddress();
    dirt.address = address;
    dirt.emails = emails;
    dirt.phone = phone;
    await collectRepo.createCollect(dirt);
    // Redirection
    Get.to(() => const CollectePage());
  }

  // pour pouvoir reccupere les données et les afficher
  Future<Map<String, Map<String, double>>> getAggregatedWasteData() async {
    List<CollectModel> collects = await collectRepo.fetchAcceptedCollects();

    Map<String, Map<String, double>> aggregatedData = {};

    for (var collect in collects) {
      if (collect.date != null) {
        DateTime date = DateFormat('yyyy-MM-dd').parse(collect.date!);
        String monthYear =
            DateFormat('MMM yyyy').format(date); // Group by month and year

        if (!aggregatedData.containsKey(monthYear)) {
          aggregatedData[monthYear] = {
            'Plastic': 0.0,
            'Glass': 0.0,
            'Metal': 0.0,
            'Organic': 0.0,
            'Paper': 0.0,
          };
        }

        // Ensure all values are non-null and of type double
        aggregatedData[monthYear]!['Plastic'] =
            (aggregatedData[monthYear]!['Plastic'] ?? 0.0) +
                (collect.plastic ?? 0.0);
        aggregatedData[monthYear]!['Glass'] =
            (aggregatedData[monthYear]!['Glass'] ?? 0.0) +
                (collect.glass ?? 0.0);
        aggregatedData[monthYear]!['Metal'] =
            (aggregatedData[monthYear]!['Metal'] ?? 0.0) +
                (collect.metal ?? 0.0);
        aggregatedData[monthYear]!['Organic'] =
            (aggregatedData[monthYear]!['Organic'] ?? 0.0) +
                (collect.organic ?? 0.0);
        aggregatedData[monthYear]!['Paper'] =
            (aggregatedData[monthYear]!['Paper'] ?? 0.0) +
                (collect.paper ?? 0.0);
      }
    }

    debugPrint("Aggregated Data: $aggregatedData");
    return aggregatedData;
  }
}
