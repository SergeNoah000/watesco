import 'package:application/auth/model/recycle_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class RecycleRepository {
  final _db = FirebaseFirestore.instance;

  // methode pour créer les dechets recyclable
  Future<void> createRecycle(RecycleModel dirt) async {
    await _db.collection("Recyclage").add(dirt.toJson()).then(
      (value) {
        Get.snackbar("Success", "Votre précollecte a été enregistrée",
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green.withValues(alpha: 0.1),
            colorText: Colors.green);
      },
    ).catchError((error) {
      Get.snackbar("Erreur", "Réessayez",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.redAccent.withValues(alpha: 0.1),
          colorText: Colors.red);
      debugPrint(error.toString());
    });
  }

  Future<List<Map<String, dynamic>>> getCategories() async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot =
          await _db.collection('Recyclage').get();
      final List<Map<String, dynamic>> categories =
          snapshot.docs.map((doc) => doc.data()).toList();
      return categories;
    } catch (e) {
      throw Exception("Erreur lors de la récupération des catégories: $e");
    }
  }

  Future<List<RecycleModel>> allDirt() async {
    final snapshot = await _db.collection("Recyclage").get();
    if (snapshot.docs.isNotEmpty) {
      final userData =
          snapshot.docs.map((e) => RecycleModel.fromSnapshot(e)).toList();
      return userData;
    } else {
      return [];
    }
  }

  Future<void> acceptProposition(RecycleModel proposition) async {
    await _db
        .collection("Recyclage")
        .doc(proposition.id)
        .update({"Validation": true});
  }

  Future<List<RecycleModel?>> getDirtDetails(String email) async {
    final snapshot = await _db
        .collection("Recyclage")
        .where("Email", isEqualTo: email)
        .get();
    if (snapshot.docs.isNotEmpty) {
      final userData =
          snapshot.docs.map((e) => RecycleModel.fromSnapshot(e)).toList();
      return userData;
    } else {
      return [];
    }
  }

  // methode pour affiche les pré collete de déchet recycle du client
  Future<void> updateRecycle(RecycleModel recycle) async {
    await _db.collection("Recyclage").doc(recycle.id).update(recycle.toJson());
  }

  Future<List<Map<String, dynamic>>> getUserRecycleCategories(
      String userEmail) async {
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
          .cast<
              Map<String,
                  dynamic>>(); // Cast de la liste à List<Map<String, dynamic>>
      return categories;
    } catch (e) {
      throw Exception("Erreur lors de la récupération des catégories: $e");
    }
  }

  // Methode pour obtenir les catégories de déchets validés
  Future<Map<String, Map<String, double>>> getValidatedWasteData() async {
    try {
      final QuerySnapshot<Map<String, dynamic>> snapshot =
          await _db.collection('Recyclage').get();

      Map<String, Map<String, double>> aggregatedData = {};

      for (var doc in snapshot.docs) {
        var recycleModel = RecycleModel.fromSnapshot(doc);
        DateTime date = DateFormat('yyyy-MM-dd').parse(recycleModel.date);
        String monthYear =
            DateFormat('MMM yyyy').format(date); // Group by month and year

        if (!aggregatedData.containsKey(monthYear)) {
          aggregatedData[monthYear] = {
            'Plastique': 0.0,
            'Verre': 0.0,
            'Metal': 0.0,
            'Organique': 0.0,
            'Papier': 0.0,
          };
        }

        for (var category in recycleModel.categories) {
          if (category['isValidated'] == true) {
            String type = category['categoryName'];
            double amount = category['kilos'];

            if (aggregatedData[monthYear]!.containsKey(type)) {
              aggregatedData[monthYear]![type] =
                  (aggregatedData[monthYear]![type] ?? 0.0) + amount;
            } else {
              // Si la catégorie n'existe pas encore pour ce mois et cette année, l'ajouter
              aggregatedData[monthYear]![type] = amount;
            }
          }
        }
      }

      debugPrint("Aggregated Data: $aggregatedData");
      return aggregatedData;
    } catch (e) {
      throw Exception(
          "Erreur lors de la récupération des données validées: $e");
    }
  }
}
