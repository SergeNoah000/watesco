import 'package:application/pages/inscription.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/get_state_manager.dart';

import '../auth/controller/login_controller.dart';



class LoginPage extends StatefulWidget {

  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  // variable for show and hide password
  bool isVisible = false;
  //we have to create global key for our form
  final formKey = GlobalKey<FormState>();


  // sign user in methode

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(LoginController());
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
              key: formKey,
              child: Column(
                children: [
                  // logo
                  Image.asset(
                    "lib/assets/login.png",
                    width: 200,
                  ),
                  const SizedBox(height: 15,
                  ),

                  //text
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Connecter vous",
                          style: TextStyle(
                            color: Colors.greenAccent,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          )),

                    ],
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
                      controller: controller.email,
                      validator: (value) {
                        if(value!.isEmpty){
                          return "Entrez l'address mail";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        //icon: Icon(Icons.mail),
                        prefixIcon: Icon(Icons.mail_outline_outlined),
                        border: InputBorder.none,
                        hintText: "Email",
                        //border: OutlineInputBorder()
                      ),
                    ),
                  ),

                  // Password field
                  Obx(
                        () => Container(
                      margin: const EdgeInsets.all(8),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey.shade100,
                      ),
                      child: TextFormField(
                        controller: controller.password,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Entrez le mot de passe";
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

                  const SizedBox(height: 10,),
                  //Login botton
                  Container(
                    height: 55,
                    width: MediaQuery.of(context).size.width * .9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.greenAccent),
                    child: TextButton(onPressed: () {
                      if (formKey.currentState!.validate()){
                        //login methode will be here
                        LoginController.instance.logUserin(controller.email.text.trim(), controller.password.text.trim());
                      }
                    },
                        child: const Text(
                          "CONNEXION",
                          style: TextStyle(color: Colors.white),
                        )),
                  ),

                  //Sign up button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text("Pas de compte ?"),
                      TextButton(onPressed: () {
                        // Navigation to sign up
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Inscription()));
                      },
                          child: const Text("Inscription",
                              style: TextStyle(color: Colors.greenAccent)))
                    ],
                  ),
                  const SizedBox(height: 15,),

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
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
