import 'package:cloud_firestore/cloud_firestore.dart';

class RecycleModel {
  final String? id;
  final List<Map<String, dynamic>> categories;
  late double totalIncome;
  String? address;
  String? emails;
  String? phone;
  final String date;
  final String time;
  bool? isAccepted;


  RecycleModel({
    this.id,
    required this.categories,
    required this.date,
    required this.time,
    required this.address,
    required this.emails,
    required this.phone,
    required this.totalIncome,
    required this.isAccepted,
  });

  // Convertir l'objet RecycleModel en une map JSON pour l'enregistrement dans Firestore
  Map<String, dynamic> toJson() {
    return {
      "Date": date,
      "Heure": time,
      "Address": address,
      "Email": emails,
      "Numero de Telephone": phone,
      "Categories": categories,
      "Prix Total": totalIncome,
      "Validation": isAccepted,
    };
  }

  // Mapper l'utilisateur récupéré de Firestore en RecycleModel
  factory RecycleModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;

    // Vérifiez que 'Categories' est une liste et que chaque élément de la liste est un Map
    List<Map<String, dynamic>> categoriesList = [];
    if (data['Categories'] is List) {
      categoriesList = (data['Categories'] as List).map((item) {
        var categoryMap = Map<String, dynamic>.from(item);
        categoryMap['kilos'] = (categoryMap['kilos'] as num?)?.toDouble() ?? 0.0;
        categoryMap['pricePerKilo'] = (categoryMap['pricePerKilo'] as num?)?.toDouble() ?? 0.0;
        return categoryMap;
      }).toList();
    }

    return RecycleModel(
      id: document.id,
      categories: categoriesList,
      totalIncome: (data['Prix Total'] as num?)?.toDouble() ?? 0.0,
      address: data['Address'] ?? '',
      phone: data['Numero de Telephone'] ?? '',
      date: data['Date'] ?? '',
      time: data['Heure'] ?? '',
      emails: data['Email'] ?? '',
      isAccepted: data['Validation'] ?? false,
    );
  }
}
