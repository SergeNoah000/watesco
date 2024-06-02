
import 'package:application/auth/model/user_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String? id;
  final String? name;
  final String? surname;
  final String? email;
  final String? address;
  final String? phone;
  final String? sector;
  final String? password;

  const UserModel({
    this.id,
    required this.name,
    required this.surname,
    required this.email,
    required this.address,
    required this.phone,
    required this.sector,
    required this.password,
  });

  toJson(){
    return {
      "Nom": name,
      "Prenom": surname,
      "Email": email,
      "Address": address,
      "Numero de Telephone": phone,
      "Secteur" : sector,
      "Mot de passe": password,
    };
  }
  /// Map user fetched from firebase to UserModel
  factory UserModel.fromSnapshot(DocumentSnapshot<Map<String, dynamic>> document) {
    final data = document.data()!;
    return UserModel(
      id: document.id,
      name: data["Nom"],
      surname: data["Prenom"],
      email: data["Email"],
      address: data["Address"],
      phone: data["Numero de Telephone"],
      sector: data["Secteur"],
      password: data["Mot de passe"]
    );
  }
}