import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/model/recycle_model.dart';
import 'package:application/pages/tranformer_interface/payement_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotificationTransformer extends StatefulWidget {
  const NotificationTransformer({super.key});

  @override
  State<NotificationTransformer> createState() => _NotificationTransformerState();
}

class _NotificationTransformerState extends State<NotificationTransformer> {
  final controller = Get.put(NotificaController());
  final controll = Get.put(RecycleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        title: const Center(
          child: Text(
            "Demande de Précollecte",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
            ),
          ),
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<RecycleModel>>(
          future: controller.getAllProposition(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text("Erreur: ${snapshot.error}"));
            } else if (snapshot.hasData) {
              final data = snapshot.data!;
              if (data.isEmpty) {
                return const Center(child: Text("Aucune demande trouvée"));
              } else {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final proposition = data[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                                leading: const Icon(Icons.person_3_outlined, color: Colors.greenAccent),
                                title: Text(
                                  "Date: ${proposition.date ?? 'Non spécifiée'}",
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("Heure: ${proposition.time ?? 'Non spécifiée'}"),
                                    Text("Email: ${proposition.emails ?? 'Non spécifié'}"),
                                    Text("Numero de Telephone: ${proposition.phone ?? 'Non spécifiée'}"),
                                    Text("Adresse: ${proposition.address ?? 'Non spécifiée'}"),
                                    const SizedBox(height: 10),
                                    if (proposition.categories != null)
                                      _buildCategories(proposition.categories!),
                                    const SizedBox(height: 10,),
                                    _buildWasteInfo("Prix Total", proposition.totalIncome ?? 0.0, 0.0, Colors.blue),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: proposition.isAccepted ?? false
                                    ? const Text(
                                  "Achats Validée",
                                  style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                                )
                                    : TextButton(
                                  onPressed: () async {
                                    // await controller.acceptProposition(proposition);
                                    // setState(() {});
                                    // Navigate to payment screen
                                    Get.offAll(() => const PaiementPage());
                                  },
                                  style: ButtonStyle(
                                    backgroundColor: MaterialStateProperty.all<Color>(Colors.greenAccent),
                                  ),
                                  child: const Text(
                                    "Valider Achats",
                                    style: TextStyle(color: Colors.white),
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
            } else {
              return const Center(child: Text("Une erreur s'est produite"));
            }
          },
        ),
      ),
    );
  }

  Widget _buildCategories(List<Map<String, dynamic>> categories) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8.0),
          child: Text(
            "Catégories",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20.0,
              color: Colors.greenAccent,
            ),
          ),
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: categories.length,
          separatorBuilder: (context, index) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final categoryData = categories[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.category, color: Colors.greenAccent),
                        const SizedBox(width: 8.0),
                        Text(
                          "${index + 1}. ${categoryData['categoryName']}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    Text(
                      "Prix par kilo: ${categoryData['pricePerKilo']} Fcfa",
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey[800],
                      ),
                    ),
                    Text(
                      "Kilos: ${categoryData['kilos']} Kg",
                      style: TextStyle(
                        fontSize: 14.0,
                        color: Colors.grey[800],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }



  Widget _buildWasteInfo(String type, double price, double kilos, Color color) {
    return Row(
      children: [
        Icon(Icons.circle, color: color, size: 10),
        const SizedBox(width: 15),
        Expanded(
          child: Text("$type: ${price.toStringAsFixed(2)} Fcfa",
            style: const TextStyle(fontSize: 16.0),
          ),
        ),
      ],
    );
  }
}

