
import 'package:application/auth/controller/collecte_controller.dart';
import 'package:application/auth/model/collecte_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CollectePage extends StatefulWidget {
  const CollectePage({super.key});

  @override
  State<CollectePage> createState() => _CollectePageState();
}

class _CollectePageState extends State<CollectePage> {

  @override
  void initState() {
    super.initState();
    final controller = Get.put(CollectController());
    controller.getUserData();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CollectController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        elevation: 0,
        title: const Text('Demande Pré collecte',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
                      children: [

                        // logo
                        Image.asset(
                          "lib/assets/camion.jpg",
                          width: 200,
                        ),
                        const SizedBox(height: 15,
                        ),

                        TextField(
                          controller: controller.date,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            labelText: "Veuillez choisir une date",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.calendar_month_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          style: const TextStyle(color: Colors.black),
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
                            prefixIcon: const Icon(Icons.access_time_outlined, color: Color(0xFF81C784)),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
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
                        const SizedBox(height: 30),
                        TextField(
                          controller: controller.plastic,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            labelText: "Poids des dechets en plastique (kg)",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.local_drink_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: controller.glass,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            labelText: "Poids des dechets en verre (kg)",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.science_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: controller.metal,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            labelText: "Poids des dechets en métal (kg)",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.local_restaurant_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: controller.organic,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            labelText: "Poids des dechet organique (kg)",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.apple_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: controller.paper,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            labelText: "Poids des dechets en papier (kg)",
                            labelStyle: const TextStyle(
                              fontSize: 16,
                              color: Colors.black,
                            ),
                            prefixIcon: const Icon(Icons.description_outlined, color: Color(0xFF81C784),),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide: const BorderSide(color: Color(0xFF81C784),),
                            ),
                          ),
                          keyboardType: TextInputType.number,
                        ),
                        const SizedBox(height: 30),

                        //Login botton
                        Container(
                          height: 55,
                          width: MediaQuery.of(context).size.width * .9,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: const Color(0xFF81C784),),
                          child: TextButton(
                              onPressed: () {

                                final dirt = CollectModel(
                                  date: controller.date.text.trim(),
                                  time: controller.time.text.trim(),
                                  address: controller.address,
                                  emails: controller.emails,
                                  phone: controller.phone,
                                  plastic: double.tryParse(controller.plastic.text) ?? 0.0,
                                  glass: double.tryParse(controller.glass.text) ?? 0.0,
                                  metal: double.tryParse(controller.metal.text) ?? 0.0,
                                  organic: double.tryParse(controller.organic.text) ?? 0.0,
                                  paper: double.tryParse(controller.paper.text) ?? 0.0,
                                  isAccepted: false,
                                );

                                // Appel de la méthode createCollect
                                controller.createCollect(dirt);
                              },
                              child: const Text(
                                "Enregistrer la Pre-collecte",
                                style: TextStyle(color: Colors.white),
                              )
                          ),
                        ),

                      ],
              ),
          ),
        ),
    );
  }
}
