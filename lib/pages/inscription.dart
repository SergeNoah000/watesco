import 'package:application/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:application/auth/model/user_model.dart';
import '../auth/controller/signup_controller.dart';

class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  // variable for show and hide password
  bool isVisible = false;
  //final hidePassword = true.obs;
  //we have to create global key for our form
  final _formKey = GlobalKey<FormState>();

  // Liste des secteurs de travail
  List<String> secteurs = [
    'Menage',
    'Entreprise',
    'Collecteur',
    'Transformateur',
    // Ajoutez d'autres secteurs au besoin
  ];

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());
    return Scaffold(
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(10),
          child : AppBar(
            backgroundColor: Colors.greenAccent,
          ),
        ),
        body: Center(
          child: SingleChildScrollView(
            child: Padding(
                padding: const EdgeInsets.all(10.0),
                child : Form(
                    key: _formKey,
                    child: Column(
                        children: [
                          // logo
                          Image.asset(
                            "lib/assets/signup.jpg",
                            width: 200,
                          ),
                          const SizedBox(height: 15,
                          ),

                          //text
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text("Bienvenue",
                                  style: TextStyle(
                                    color: Colors.greenAccent,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  )),

                            ],
                          ),

                          // name field
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child: TextFormField(
                              controller : controller.name,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return "Entrez votre nom";
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                //icon: Icon(Icons.person),
                                prefixIcon: Icon(Icons.person_outline_outlined),
                                border: InputBorder.none,
                                hintText: "Nom",
                              ),
                            ),
                          ),

                          //surname
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child: TextFormField(
                              controller : controller.surname,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return "Entrez votre Prenom";
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                //icon: Icon(Icons.person),
                                prefixIcon: Icon(Icons.person_outline_outlined),
                                border: InputBorder.none,
                                hintText: "Prenom",
                              ),
                            ),
                          ),

                          // Email field
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child: TextFormField(
                              controller : controller.email,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return "Entrez l'address mail";
                                }
                                final emailRegExp = RegExp(r'^[\w\.-]+@[\w\.-]+\.[\w]{2,4}$');

                                if(!emailRegExp.hasMatch(value)){
                                  return'Invalid email address';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                //icon: Icon(Icons.mail),
                                prefixIcon: Icon(Icons.mail_outline_outlined),
                                border: InputBorder.none,
                                hintText: "Email",
                              ),
                            ),
                          ),

                          //location
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child: TextFormField(
                              controller : controller.address,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return "Entrez la localisation";
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                //icon: Icon(Icons.person),
                                prefixIcon: Icon(Icons.location_city_outlined),
                                border: InputBorder.none,
                                hintText: "Localisation",
                              ),
                            ),
                          ),

                          //phone
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child: TextFormField(
                              controller : controller.phone,
                              validator: (value) {
                                if(value!.isEmpty){
                                  return "Entrez votre numero de telephone";
                                }
                                final phoneRegExp = RegExp(r'^\d{9}$');

                                if(!phoneRegExp.hasMatch(value)){
                                  return'Numero de telephone invalid';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                //icon: Icon(Icons.person),
                                prefixIcon: Icon(Icons.phone),
                                border: InputBorder.none,
                                hintText: "Telephone",
                              ),
                            ),
                          ),

                          //secteur
                          Container(
                            margin: const EdgeInsets.all(8),
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.grey.shade100,
                            ),
                            child :Obx(
                                  () => DropdownButtonFormField<String>(
                                value: controller.sector.value.isNotEmpty ? controller.sector.value : null,
                                items: secteurs.map((String secteur) {
                                  return DropdownMenuItem<String>(
                                    value: secteur,
                                    child: Text(secteur),
                                  );
                                }).toList(),
                                onChanged: (String? newValue) {
                                  if (newValue != null) {
                                    controller.sector.value = newValue;
                                  }
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Veuillez sélectionner un secteur';
                                  }
                                  return null;
                                },
                                decoration: const InputDecoration(
                                  prefixIcon: Icon(Icons.home_outlined),
                                  border: InputBorder.none,
                                  hintText: 'Sélectionnez un secteur',
                                ),
                              ),
                            ),
                          ),

                          // Password field
                          Obx(
                                () => Container(
                              margin: const EdgeInsets.all(8),
                              padding:
                              const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.grey.shade100,
                              ),
                              child: TextFormField(
                                controller : controller.password,
                                validator: (value) {
                                  if(value!.isEmpty){
                                    return "Entrez le mot de passe";
                                  }
                                  if (value.length < 10) {
                                    return 'le mot de passe doit contenir 10 lettre';
                                  }
                                  if (!value.contains(RegExp(r'[A-Z]'))){
                                    return 'Le mot de passe doit contenir au moin une majiscule';
                                  }
                                  if (!value.contains(RegExp(r'[0-9]'))){
                                    return 'Le mot de passe doit contenir au moins un chiffre';
                                  }
                                  if(!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))){
                                    return 'Le mot de passe doit contenir au moins un caractere special';
                                  }
                                  return null;
                                },
                                obscureText: controller.hidePassword.value,
                                decoration: InputDecoration(
                                  //icon: Icon(Icons.lock),
                                  prefixIcon: const Icon(Icons.lock_outlined),
                                  border: InputBorder.none,
                                  hintText: "Mot de passe",
                                  suffixIcon: Obx(
                                        () => IconButton(
                                      onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                                      icon: Icon(
                                        controller.hidePassword.value ? Icons.visibility_off : Icons.visibility,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // Confirm field

                          const SizedBox(height: 10,),
                          //Login botton
                          Container(
                            height: 55,
                            width: MediaQuery.of(context).size.width * .9,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                                color: Colors.greenAccent),
                            child: TextButton(onPressed: () {
                              if (_formKey.currentState!.validate()){
                                final user = UserModel(
                                    name: controller.name.text.trim(),
                                    surname: controller.surname.text.trim(),
                                    email: controller.email.text.trim(),
                                    address: controller.address.text.trim(),
                                    phone: controller.phone.text.trim(),
                                    password: controller.password.text.trim(),
                                    sector: controller.sector.value);

                                //signup methode will be here
                                SignupController.instance.createUser(user);
                              }
                            },
                                child: const Text(
                                  "INSCRIPTION",
                                  style: TextStyle(color: Colors.white),
                                )),
                          ),

                          //Sign up button
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              const Text("Vous avez déjà un compte ?"),
                              TextButton(onPressed: () {
                                // Navigation to sign up
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => const LoginPage()));
                              },
                                  child: const Text("Connexion",
                                      style: TextStyle(color: Colors.greenAccent)))
                            ],
                          ),
                          const SizedBox(height: 10,),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Text("Où"),
                              const SizedBox(height: 15,),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  icon: const Image(image: AssetImage("lib/assets/google.png"), width: 20.0,),
                                  onPressed: () {},
                                  label: const Text("Connecter vous avec Google"),

                                ),
                              )
                            ],
                          ),
                        ]
                    )
                )
            ),
          ),
        )
    );
  }
}
