import 'package:application/auth/controller/payment_controller.dart';
import 'package:application/auth/model/payment_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentFormPage extends StatefulWidget {
  const PaymentFormPage({super.key});

  @override
  PaymentFormPageState createState() => PaymentFormPageState();
}

class PaymentFormPageState extends State<PaymentFormPage> {
  String selectedPaymentMethod = 'Orange Money';
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PaymentController());

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF81C784),
        title: const Center(
          child: Text(
            "Formulaire de Paiement",
            style: TextStyle(
              fontSize: 25,
              color: Colors.white,
              fontWeight: FontWeight.w500,
              letterSpacing: 1,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'Mode de paiement',
                  border: OutlineInputBorder(),
                ),
                initialValue: selectedPaymentMethod,
                items: const [
                  DropdownMenuItem(
                    value: 'Orange Money',
                    child: Text('Orange Money'),
                  ),
                  DropdownMenuItem(
                    value: 'MTN Money',
                    child: Text('MTN Money'),
                  ),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedPaymentMethod = value!;
                  });
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez sélectionner un mode de paiement';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller.phone,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  labelText: 'Numero de Telephone',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le numero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller.desphone,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  labelText: 'Numero de Telephone du Destinataire',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le numero';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: controller.amount,
                decoration: const InputDecoration(
                  prefixIcon: Icon(Icons.attach_money_outlined),
                  labelText: 'Montant',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Veuillez entrer le montant';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Veuillez entrer un montant valide';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: const Color(0xFF81C784),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final money = PaymentModel(
                      date: DateTime.now().toString(),
                      desphone: controller.desphone.text.trim(),
                      phone: controller.phone.text.trim(),
                      amount: double.tryParse(controller.amount.text) ?? 0.0,
                      selectedPayment: selectedPaymentMethod,
                    );

                    controller.createPayment(money);
                  }
                },
                child: const Text(
                  'Valider le paiement',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
