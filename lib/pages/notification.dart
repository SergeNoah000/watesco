import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/auth/model/collecte_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final controller = Get.put(NotificaController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Center(
          child: Text(
            "Liste des demande effectuer",
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<CollectModel>>(
          future: controller.getAllCommand(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              if (snapshot.hasData) {
                final dataList = snapshot.data!;
                if (dataList.isEmpty) {
                  return const Center(child: Text("Aucune demande trouvée"));
                } else {
                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: dataList.length,
                    itemBuilder: (context, index) {
                      final data = dataList[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0), // Marge entre les cartes
                        child: Card(
                          color: Colors.grey.shade100,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.person_3_outlined, color: Color(0xFF81C784),),
                                  title: Text(
                                    "Date: ${data.date}",
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  subtitle: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Heure: ${data.time}"),
                                      Text("Email: ${data.emails}"),
                                      Text("Numero de Telephone: ${data.phone}"),
                                      Text("Adresse: ${data.address}"),
                                      const SizedBox(height: 10),
                                      _buildWasteInfo("Plastique", data.plastic ?? 0.0, Colors.blue),
                                      _buildWasteInfo("Verre", data.glass ?? 0.0, Colors.green),
                                      _buildWasteInfo("Métal", data.metal ?? 0.0, Colors.grey),
                                      _buildWasteInfo("Organique", data.organic ?? 0.0, Colors.brown),
                                      _buildWasteInfo("Papier", data.paper ?? 0.0, Colors.orange),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10), // Espacement entre le contenu et le bouton
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    data.isAccepted ? "Précollecte Validée" : "En Attente",
                                    style: TextStyle(
                                      color: data.isAccepted ? const Color(0xFF81C784) : Colors.orange,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              } else if (snapshot.hasError) {
                return Center(child: Text("Erreur: ${snapshot.error}"));
              } else {
                return const Center(child: Text("Une erreur s'est produite"));
              }
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }

  Widget _buildWasteInfo(String type, double quantity, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 10),
        const SizedBox(width: 15),
        Text("$type (Kg): ${quantity.toStringAsFixed(2)}"),
      ],
    );
  }
}
