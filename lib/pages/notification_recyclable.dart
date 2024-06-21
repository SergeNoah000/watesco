import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/pages/navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final controller = Get.put(NotificaController());

  @override
  void initState() {
    super.initState();
    controller.filterUserRecyclesByCategory('Plastique');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Text(
          'Liste des demande effectuer',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.offAll(() => const NavigationBarView());
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              alignment: WrapAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterUserRecyclesByCategory('Plastique'),
                  child: const Text('Plastique'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xFF81C784),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterUserRecyclesByCategory('Verre'),
                  child: const Text('Verre'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterUserRecyclesByCategory('Metal'),
                  child: const Text('Metal'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.brown,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterUserRecyclesByCategory('Organique'),
                  child: const Text('Organique'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterUserRecyclesByCategory('Papier'),
                  child: const Text('Papier'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (controller.filteredUserRecycles.isEmpty) {
                return const Center(
                  child: Text('Aucune Données trouvée'),
                );
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.filteredUserRecycles.length,
                  itemBuilder: (context, index) {
                    final recycle = controller.filteredUserRecycles[index];
                    final category = recycle.categories.firstWhere(
                          (cat) => cat['categoryName'] == controller.selectedUserCategory.value,
                      orElse: () => {},
                    );

                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.location_on, color: Color(0xFF81C784)),
                                    const SizedBox(width: 5),
                                    Text(
                                      recycle.address ?? '',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                const Icon(Icons.date_range, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text(recycle.date),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.access_time, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text(recycle.time),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.email, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text('${recycle.emails}'),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.phone, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text('${recycle.phone}'),
                              ],
                            ),
                            const Divider(height: 20, thickness: 1),
                            const Center(
                              child: Text(
                                'Catégorie',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                  color: Color(0xFF81C784),
                                ),
                              ),
                            ),
                            Text(
                              '${category['categoryName']}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.scale, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text('Kilos: ${category['kilos']} Kg'),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.monetization_on, color: Color(0xFF81C784),),
                                const SizedBox(width: 5),
                                Text('Prix par Kilo: ${category['pricePerKilo']} Fcfa'),
                              ],
                            ),
                            const SizedBox(height: 10),
                            if (!(category['isValidated'] ?? false))
                              const Align(
                                child: Text(
                                  'En attente',
                                  style: TextStyle(
                                    color: Colors.orange, // Choisissez la couleur que vous préférez
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            if (category['isValidated'] ?? false)
                              const Center(
                                child: Text(
                                  'Commande validée',
                                  style: TextStyle(
                                    color: Color(0xFF81C784), // Choisissez la couleur que vous préférez
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}