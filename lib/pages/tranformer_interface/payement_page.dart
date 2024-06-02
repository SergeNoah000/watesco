import 'package:application/auth/controller/payment_controller.dart';
import 'package:application/pages/navigation_bar.dart';
import 'package:application/pages/tranformer_interface/nav_bar.dart';
import 'package:application/pages/tranformer_interface/transaction_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaiementPage extends StatefulWidget {
  const PaiementPage({super.key});

  @override
  State<PaiementPage> createState() => _PaiementPageState();
}

class _PaiementPageState extends State<PaiementPage> {

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.greenAccent,
        elevation: 0,
        title: const Text('Paiement', style: TextStyle(color: Colors.white)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            // Navigate to login screen
            Get.offAll(() => const NavBar());
          },
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Form(
              key: _formKey, // Use the form key here
              child: Column(
                children: [
                  // logo
                  Image.asset(
                    "lib/assets/Payment.jpg",
                    width: 200,
                  ),
                  const SizedBox(height: 15),

                  // text
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text("Entrez vos informations",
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
                        if (value == null || value.isEmpty) {
                          return "Entrez l'adresse mail";
                        }
                        final emailRegExp =
                        RegExp(r'^[\w\.-]+@[\w\.-]+\.[\w]{2,4}$');

                        if (!emailRegExp.hasMatch(value)) {
                          return 'Invalid email address';
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.mail_outline_outlined),
                        border: InputBorder.none,
                        hintText: "Email",
                      ),
                    ),
                  ),

                  // Amount field
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey.shade100,
                    ),
                    child: TextFormField(
                      controller: controller.amount,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Entrez le montant";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.comment_bank_outlined),
                        border: InputBorder.none,
                        hintText: "Montant",
                      ),
                    ),
                  ),

                  // Reference field
                  Container(
                    margin: const EdgeInsets.all(8),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: Colors.grey.shade100,
                    ),
                    child: TextFormField(
                      controller: controller.reference,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Entrez la reference";
                        }
                        return null;
                      },
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.comment_bank_outlined),
                        border: InputBorder.none,
                        hintText: "Reference",
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  // Payment button
                  Container(
                    height: 55,
                    width: MediaQuery
                        .of(context)
                        .size
                        .width * .9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.greenAccent),
                    child: TextButton(
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context) => TransactionPage(
                              amount: controller.amount.text,
                              email: controller.email.text,
                              reference: controller.reference.text,
                            )));
                      },
                      child: const Text(
                        "Effectuer Paiement",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}