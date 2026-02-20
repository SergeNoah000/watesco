import 'package:cloud_firestore/cloud_firestore.dart';

class CollectModel {
  final String? id;
  final String? date;
  final String? time;
  String? address;
  String? emails;
  String? phone;
  bool isAccepted;
  final double? plastic;
  final double? glass;
  final double? metal;
  final double? organic;
  final double? paper;

  CollectModel({
    this.id,
    required this.date,
    required this.time,
    required this.address,
    required this.emails,
    required this.phone,
    required this.isAccepted,
    required this.plastic,
    required this.glass,
    required this.metal,
    required this.organic,
    required this.paper,
  });

  toJson() {
    return {
      "Date": date,
      "Heure": time,
      "Email": emails,
      "Address": address,
      "Numero de Telephone": phone,
      "Plastique": plastic,
      "Verre": glass,
      "Metal": metal,
      "Organique": organic,
      "Papier": paper,
      "Validation": isAccepted
    };
  }

  /// Map user fetched from firebase to CollectModel
  factory CollectModel.fromSnapshot(
      DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;
    return CollectModel(
      id: document.id,
      date: data["Date"],
      time: data["Heure"],
      address: data["Address"],
      phone: data["Numero de Telephone"],
      plastic: (data["Plastique"] is int)
          ? (data["Plastique"] as int).toDouble()
          : data["Plastique"],
      glass: (data["Verre"] is int)
          ? (data["Verre"] as int).toDouble()
          : data["Verre"],
      metal: (data["Metal"] is int)
          ? (data["Metal"] as int).toDouble()
          : data["Metal"],
      organic: (data["Organique"] is int)
          ? (data["Organique"] as int).toDouble()
          : data["Organique"],
      paper: (data["Papier"] is int)
          ? (data["Papier"] as int).toDouble()
          : data["Papier"],
      isAccepted: data["Validation"] ?? false,
      emails: data["Email"],
    );
  }
}
