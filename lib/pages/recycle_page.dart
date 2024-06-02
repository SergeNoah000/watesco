import 'package:application/auth/controller/recycle_controller.dart';
import 'package:application/auth/model/recycle_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

// Classe pour stocker les informations de chaque catégorie sélectionnée
class CategoryInfo {
  String categoryName;
  double pricePerKilo;
  double kilos;

  CategoryInfo(this.categoryName, this.pricePerKilo, this.kilos);
}

class RecyclagePage extends StatefulWidget {
  const RecyclagePage({super.key});

  @override
  State<RecyclagePage> createState() => _RecyclagePageState();
}

class _RecyclagePageState extends State<RecyclagePage> {
  List<CategoryInfo> selectedCategories = []; // Liste pour stocker les catégories sélectionnées
  double totalIncome = 0; // Prix total de toutes les catégories sélectionnées
  CategoryInfo? currentCategory; // Catégorie actuellement sélectionnée pour la modification

  final RecycleController controller = Get.put(RecycleController());

  void updateIncome() {
    setState(() {
      totalIncome = selectedCategories.fold(
          0, (sum, item) => sum + (item.pricePerKilo * item.kilos));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        elevation: 0,
        //title: const Text('Retour'), // Ajout du titre 'Retour' à la place du titre de la page
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                width: MediaQuery.of(context).size.width,
                color: Colors.greenAccent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 40),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Kilo',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          'Prix',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    for (var category in selectedCategories)
                      Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${category.kilos.toStringAsFixed(2)} kg',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                '+ ${(category.pricePerKilo * category.kilos).toStringAsFixed(2)} Fcfa',
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            category.categoryName,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 10),
                    Text(
                      'Prix Total: ${totalIncome.toStringAsFixed(2)} Fcfa',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              if (currentCategory != null)
                Container(
                  padding: const EdgeInsets.all(16.0),
                  color: Colors.greenAccent,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        currentCategory!.categoryName,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      Slider(
                        value: currentCategory!.kilos,
                        min: 0,
                        max: 100,
                        divisions: 100,
                        label: currentCategory!.kilos.toStringAsFixed(2),
                        onChanged: (value) {
                          setState(() {
                            currentCategory!.kilos = value;
                            updateIncome();
                          });
                        },
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: GridView.count(
                  crossAxisCount: 2,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  shrinkWrap: true,
                  children: [
                    _buildCategoryButton(
                        'Plastique', 'lib/assets/plastique.png', Colors.blue, 3.125),
                    _buildCategoryButton(
                        'Verre', 'lib/assets/verre.png', Colors.green, 2.75),
                    _buildCategoryButton(
                        'Organique', 'lib/assets/organic.png', Colors.red, 4.50),
                    _buildCategoryButton(
                        'Metal', 'lib/assets/metal.png', Colors.grey, 5.20),
                    _buildCategoryButton(
                        'Papier', 'lib/assets/paper.jpeg', Colors.brown, 1.80),
                  ],
                ),
              ),
              TextField(
                controller: controller.date,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  labelText: "Veuillez choisir une date",
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  prefixIcon: const Icon(Icons.calendar_month_outlined, color: Colors.greenAccent),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.greenAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.greenAccent),
                  ),
                ),
                onTap: () async {
                  DateTime? datetime = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2000),
                    lastDate: DateTime(2030),
                  );

                  if (datetime != null) {
                    String formattedDate = DateFormat('yyyy-MM-dd').format(datetime);
                    controller.date.text = formattedDate;
                  }
                },
              ),
              const SizedBox(height: 30),
              TextField(
                controller: controller.time,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  labelText: "Veuillez choisir l'heure",
                  labelStyle: const TextStyle(
                    fontSize: 16,
                    color: Colors.black,
                  ),
                  prefixIcon: const Icon(Icons.access_time_outlined, color: Colors.greenAccent),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.greenAccent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(color: Colors.greenAccent),
                  ),
                ),
                onTap: () async {
                  var time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (time != null) {
                    controller.time.text = time.format(context);
                  }
                },
              ),
              const SizedBox(height: 15),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  height: 55,
                  width: MediaQuery.of(context).size.width * .9,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.greenAccent,
                  ),
                  child: TextButton(
                    onPressed: () {
                      // Ajout des catégories sélectionnées au contrôleur avant la création
                      for (var category in selectedCategories) {
                        controller.addCategory(
                            category.categoryName, category.pricePerKilo, category.kilos);
                      }
                      final dirt = RecycleModel(
                        date: controller.date.text.trim(),
                        time: controller.time.text.trim(),
                        address: controller.address,
                        emails: controller.emails,
                        phone: controller.phone,
                        categories: controller.categories,
                        totalIncome: controller.getTotalIncome(),
                        isAccepted: false,
                      );
                      controller.createRecycle(dirt);
                    },
                    child: const Text(
                      "Enregistrer la Pre-collecte",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton(String title, String imagePath, Color color, double pricePerKilo) {
    return TextButton(
      onPressed: () {
        setState(() {
          var existingCategory = selectedCategories.firstWhere(
                (category) => category.categoryName == title,
            orElse: () => CategoryInfo(title, 50, 0),
          );

          if (!selectedCategories.contains(existingCategory)) {
            selectedCategories.add(existingCategory);
          }

          currentCategory = existingCategory;
        });
      },
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(Colors.white), // Couleur de fond blanche
        foregroundColor: MaterialStateProperty.all<Color>(Colors.black),
        shadowColor: MaterialStateProperty.all<Color>(Colors.black.withOpacity(0.3)), // Couleur du texte noire
        elevation: MaterialStateProperty.all<double>(2),
        shape: MaterialStateProperty.all<OutlinedBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            // side: const BorderSide(color: Colors.black), // Contour noir
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            imagePath,
            width: 70,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black), // Texte en noir
          ),
        ],
      ),
    );
  }
}