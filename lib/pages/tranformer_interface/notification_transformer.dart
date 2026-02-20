import 'package:application/pages/tranformer_interface/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:application/auth/controller/notification_controller.dart';
import 'package:application/auth/controller/recycle_controller.dart';

class NotificationTransformer extends StatefulWidget {
  const NotificationTransformer({super.key});

  @override
  State<NotificationTransformer> createState() => _NotificationTransformerState();
}

class _NotificationTransformerState extends State<NotificationTransformer> {
  final controller = Get.put(NotificaController());
  final controll = Get.put(RecycleController());

  @override
  void initState() {
    super.initState();
    // Appeler la méthode filterRecyclesByCategory avec la catégorie "Plastique" lors de l'initialisation de la page
    controller.filterRecyclesByCategory('Plastique');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Text(
          'Liste des demandes',
          style: TextStyle(color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.offAll(() => const NavBar());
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
                  onPressed: () => controller.filterRecyclesByCategory('Plastique'),
                  child: const Text('Plastique'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: const Color(0xFF81C784),
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterRecyclesByCategory('Verre'),
                  child: const Text('Verre'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.grey,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterRecyclesByCategory('Metal'),
                  child: const Text('Metal'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.brown,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterRecyclesByCategory('Organique'),
                  child: const Text('Organique'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.orangeAccent,
                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                  ),
                  onPressed: () => controller.filterRecyclesByCategory('Papier'),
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

              if (controller.filteredRecycles.isEmpty) {
                return const Center(
                  child: Text('Aucune Donnée trouvée'),
                );
              }
              return Expanded(
                child: ListView.builder(
                  itemCount: controller.filteredRecycles.length,
                  itemBuilder: (context, index) {
                    final recycle = controller.filteredRecycles[index];
                    final category = recycle.categories.firstWhere(
                          (cat) => cat['categoryName'] == controller.selectedCategory.value,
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
                                    const Icon(Icons.location_on, color: Color(0xFF81C784),),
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
                                const Icon(Icons.access_time, color: Color(0xFF81C784)),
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
                            if (!(category['isValidated'] ?? true))
                              Center(
                                child: ElevatedButton(
                                  onPressed: () {
                                    controller.validateCategory(recycle, category['categoryName']);
                                    Get.find<NotificaController>().update();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    backgroundColor: const Color(0xFF81C784),
                                    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                                  ),
                                  child: const Text('Valider Achats'),
                                ),
                              ),
                            if (category['isValidated'] ?? false)
                              const Center(
                                child: Text(
                                  'Achats validé',
                                  style: TextStyle(
                                    color: Color(0xFF81C784),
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

// import 'package:application/pages/tranformer_interface/nav_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:application/auth/controller/notification_controller.dart';
// import 'package:application/auth/controller/recycle_controller.dart';
// import 'package:application/pages/tranformer_interface/transaction_page.dart';
//
// class NotificationTransformer extends StatefulWidget {
//   const NotificationTransformer({super.key});
//
//   @override
//   State<NotificationTransformer> createState() => _NotificationTransformerState();
// }
//
// class _NotificationTransformerState extends State<NotificationTransformer> {
//   final controller = Get.put(NotificaController());
//   final controll = Get.put(RecycleController());
//
//   @override
//   void initState() {
//     super.initState();
//     // Appeler la méthode filterRecyclesByCategory avec la catégorie "Plastique" lors de l'initialisation de la page
//     controller.filterRecyclesByCategory('Plastique');
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF81C784),
//         title: const Text(
//           'Liste des demandes',
//           style: TextStyle(color: Colors.white),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Get.offAll(() => const NavBar());
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(10.0),
//         child: Column(
//           children: [
//             Wrap(
//               spacing: 8.0,
//               runSpacing: 4.0,
//               alignment: WrapAlignment.center,
//               children: [
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.blueAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                   ),
//                   onPressed: () => controller.filterRecyclesByCategory('Plastique'),
//                   child: const Text('Plastique'),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: const Color(0xFF81C784),
//                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                   ),
//                   onPressed: () => controller.filterRecyclesByCategory('Verre'),
//                   child: const Text('Verre'),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.grey,
//                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                   ),
//                   onPressed: () => controller.filterRecyclesByCategory('Metal'),
//                   child: const Text('Metal'),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.brown,
//                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                   ),
//                   onPressed: () => controller.filterRecyclesByCategory('Organique'),
//                   child: const Text('Organique'),
//                 ),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     foregroundColor: Colors.white,
//                     backgroundColor: Colors.orangeAccent,
//                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                   ),
//                   onPressed: () => controller.filterRecyclesByCategory('Papier'),
//                   child: const Text('Papier'),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             Obx(() {
//               if (controller.isLoading.value) {
//                 return const Center(
//                   child: CircularProgressIndicator(),
//                 );
//               }
//
//               if (controller.filteredRecycles.isEmpty) {
//                 return const Center(
//                   child: Text('Aucune Donnée trouvée'),
//                 );
//               }
//               return Expanded(
//                 child: ListView.builder(
//                   itemCount: controller.filteredRecycles.length,
//                   itemBuilder: (context, index) {
//                     final recycle = controller.filteredRecycles[index];
//                     final category = recycle.categories.firstWhere(
//                           (cat) => cat['categoryName'] == controller.selectedCategory.value,
//                       orElse: () => {},
//                     );
//
//                     return Card(
//                       margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
//                       elevation: 6,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(15),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Row(
//                                   children: [
//                                     const Icon(Icons.location_on, color: Color(0xFF81C784),),
//                                     const SizedBox(width: 5),
//                                     Text(
//                                       recycle.address ?? '',
//                                       style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 10),
//                             Row(
//                               children: [
//                                 const Icon(Icons.date_range, color: Color(0xFF81C784),),
//                                 const SizedBox(width: 5),
//                                 Text(recycle.date),
//                               ],
//                             ),
//                             const SizedBox(height: 5),
//                             Row(
//                               children: [
//                                 const Icon(Icons.access_time, color: Color(0xFF81C784)),
//                                 const SizedBox(width: 5),
//                                 Text(recycle.time),
//                               ],
//                             ),
//                             const SizedBox(height: 5),
//                             Row(
//                               children: [
//                                 const Icon(Icons.email, color: Color(0xFF81C784),),
//                                 const SizedBox(width: 5),
//                                 Text('${recycle.emails}'),
//                               ],
//                             ),
//                             const SizedBox(height: 5),
//                             Row(
//                               children: [
//                                 const Icon(Icons.phone, color: Color(0xFF81C784),),
//                                 const SizedBox(width: 5),
//                                 Text('${recycle.phone}'),
//                               ],
//                             ),
//                             const Divider(height: 20, thickness: 1),
//                             const Center(
//                               child: Text(
//                                 'Catégorie',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 20,
//                                   color: Color(0xFF81C784),
//                                 ),
//                               ),
//                             ),
//                             Text(
//                               '${category['categoryName']}',
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                             const SizedBox(height: 5),
//                             Row(
//                               children: [
//                                 const Icon(Icons.scale, color: Color(0xFF81C784),),
//                                 const SizedBox(width: 5),
//                                 Text('Kilos: ${category['kilos']} Kg'),
//                               ],
//                             ),
//                             const SizedBox(height: 5),
//                             Row(
//                               children: [
//                                 const Icon(Icons.monetization_on, color: Color(0xFF81C784),),
//                                 const SizedBox(width: 5),
//                                 Text('Prix par Kilo: ${category['pricePerKilo']} Fcfa'),
//                               ],
//                             ),
//                             const SizedBox(height: 10),
//                             if (!(category['isValidated'] ?? true))
//                               Center(
//                                 child: ElevatedButton(
//                                   onPressed: () {
//                                     // Naviguer vers la page de paiement
//                                     Get.to(() => TransactionPage(
//                                       amount: (category['kilos'] * category['pricePerKilo']).toString(),
//                                       email: recycle.emails ?? '',  // Corrected string interpolation
//                                       reference: 'Payment for ${category['categoryName']}',
//                                       onPaymentValidated: () {
//                                         // Mettre à jour l'état après le paiement
//                                         setState(() {
//                                           category['isValidated'] = true;
//                                         });
//                                       },
//                                     ));
//                                   },
//                                   style: ElevatedButton.styleFrom(
//                                     foregroundColor: Colors.white,
//                                     backgroundColor: const Color(0xFF81C784),
//                                     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//                                   ),
//                                   child: const Text('Valider Achats'),
//                                 ),
//                               ),
//                             if (category['isValidated'] ?? false)
//                               const Center(
//                                 child: Text(
//                                   'Achats validé',
//                                   style: TextStyle(
//                                     color: Color(0xFF81C784),
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
//
