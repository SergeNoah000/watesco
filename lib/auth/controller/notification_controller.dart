import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/model/collecte_model.dart';
import 'package:application/auth/model/recycle_model.dart';
import 'package:application/repository/authentification_repository.dart';
import 'package:application/repository/collect_repository/collecte_repository.dart';
import 'package:application/repository/recycle_repository/recycle_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificaController extends GetxController {
  static NotificaController get instance => Get.find();

  final categories = <Map<String, dynamic>>[].obs;

  final _collectRepo = Get.put(CollectRepository());
  final _RecycleRepo = Get.put(RecycleRepository());
  final _authRepo = Get.put(AuthentificationRepository());

  Future<List<CollectModel>> getAllDemand() async {
    return await _collectRepo.allDirt();
  }

  Future<void> acceptDemand(CollectModel model) async {
    await _collectRepo.acceptDemand(model);
    model.isAccepted = true;
    update();
  }

  Future<List<CollectModel>> getAllCommand() async {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      final dirtDetails = await _collectRepo.getDirtDetails(email);
      return dirtDetails?.whereType<CollectModel>().toList() ?? [];
    }
    return [];
  }

  Future<List<RecycleModel>> getAllRecite() async {
    final email = _authRepo.firebaseUser.value?.email;
    if (email != null) {
      final dirtDetails = await _RecycleRepo.getDirtDetails(email);
      return dirtDetails?.whereType<RecycleModel>().toList() ?? [];
    }
    return [];
  }

  Future<List<RecycleModel>> getAllProposition() async {
    return await _RecycleRepo.allDirt();
  }

  Future<void> acceptProposition(RecycleModel proposition) async {
    await _RecycleRepo.acceptProposition(proposition);
    proposition.isAccepted = true;
    update();
  }
}
