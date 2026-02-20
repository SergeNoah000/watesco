import 'package:flutter/material.dart';
import 'package:cinetpay/cinetpay.dart';

class TransactionPage extends StatelessWidget {
  final String amount;
  final String email;
  final String reference;

  const TransactionPage(
      {super.key,
      required this.amount,
      required this.email,
      required this.reference});

  @override
  Widget build(BuildContext context) {
    // Generate a unique transaction ID
    String transactionId = DateTime.now().millisecondsSinceEpoch.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction'),
        backgroundColor: const Color(0xFF81C784),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => Dialog(
                child: CinetPayCheckout(
                  title: 'Paiement',
                  titleStyle: const TextStyle(color: Colors.white),
                  titleBackgroundColor: const Color(0xFF81C784),
                  configData: const <String, dynamic>{
                    'apikey': '332015080666ae6ebf200b4.69596896',
                    'site_id': 5873871,
                    'notify_url': 'https://mondomaine.com/notify/'
                  },
                  paymentData: <String, dynamic>{
                    'transaction_id':
                        transactionId, // Using dynamically generated transaction_id
                    'amount': double.parse(amount),
                    'currency': 'XAF',
                    'channels': 'ALL',
                    'description':
                        'Payment for $reference' // Using reference in description
                    //'lang': "FR",
                  },
                  waitResponse: (response) {
                    debugPrint('Payment response: $response');
                    // Inspect the response to understand what's returned
                  },
                  onError: (error) {
                    debugPrint('Payment error: $error');
                    // Inspect the error to understand what went wrong
                  },
                ),
              ),
            );
          },
          child: const Text('Payer maintenant'),
        ),
      ),
    );
  }
}

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// class TransactionPage extends StatelessWidget {
//   final String amount;
//   final String email;
//   final String reference;
//   final VoidCallback onPaymentValidated;
//
//   TransactionPage({
//     Key? key,
//     required this.amount,
//     required this.email,
//     required this.reference,
//     required this.onPaymentValidated,
//   }) : super(key: key);
//
//   // Generate a unique transaction ID
//   String transactionId = DateTime.now().millisecondsSinceEpoch.toString();
//
//   Future<void> initiatePayment(BuildContext context) async {
//     final url = Uri.parse('https://api-checkout.cinetpay.com/v2/payment');
//
//     try {
//       // Convert the amount string to double
//       final amountDouble = double.parse(amount);
//       // Round the double to an integer
//       final amountInteger = amountDouble.round();
//       final response = await http.post(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//         },
//         body: jsonEncode({
//           'api_key': '332015080666ae6ebf200b4.69596896',
//           'site_id': 5873871,
//           'transaction_id': transactionId,
//           'amount': amountInteger,
//           'currency': 'XAF',
//           'channels': 'ALL',
//           'description': 'Paiement pour $reference',
//           'customerEmail': email,
//           'notify_url': 'https://mondomaine.com/notify/',
//         }),
//       );
//
//       if (response.statusCode == 200) {
//         final result = jsonDecode(response.body);
//         print('Response from CinetPay: $result');
//         if (result['code'] == 201) {
//           // Transaction created successfully, now fetch payment methods
//           final paymentToken = result['data']['payment_token'];
//           await fetchPaymentMethods(paymentToken, context);
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Le paiement a échoué. Veuillez réessayer.')),
//           );
//         }
//       } else {
//         print('HTTP Error: ${response.statusCode}');
//         print('Response body: ${response.body}');
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Une erreur est survenue: ${response.reasonPhrase}')),
//         );
//       }
//     } catch (e) {
//       print('Exception during payment initiation: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Une exception est survenue: $e')),
//       );
//     }
//   }
//
//   Future<void> fetchPaymentMethods(String paymentToken, BuildContext context) async {
//     final url = Uri.parse('https://api-checkout.cinetpay.com/v2/payment/$paymentToken');
//
//     try {
//       final response = await http.get(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//         },
//       );
//
//       if (response.statusCode == 200) {
//         final result = jsonDecode(response.body);
//         print('Payment details: $result');
//
//         // Check if payment methods are available
//         if (result['code'] == 200 && result['data']['payment_methods'] != null) {
//           List<dynamic> paymentMethods = result['data']['payment_methods'];
//
//           // Display options to the user, for example in a dialog
//           await showDialog(
//             context: context,
//             builder: (context) => AlertDialog(
//               title: const Text('Choisir une méthode de paiement'),
//               content: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: paymentMethods.map((method) => ListTile(
//                   title: Text(method['name']),
//                   onTap: () {
//                     Navigator.of(context).pop(); // Close the dialog
//                     // Optionally, you might proceed with the selected payment method
//                     // Example: initiatePaymentWithSelectedMethod(paymentToken, method);
//                   },
//                 )).toList(),
//               ),
//             ),
//           );
//         } else {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Aucune méthode de paiement disponible pour cette transaction.')),
//           );
//         }
//       } else {
//         print('HTTP Error: ${response.statusCode}');
//         print('Response body: ${response.body}');
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Une erreur est survenue lors de la récupération des méthodes de paiement.')),
//         );
//       }
//     } catch (e) {
//       print('Exception during fetchPaymentMethods: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Une exception est survenue lors de la récupération des méthodes de paiement.')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF81C784),
//         title: const Text('Paiement', style: TextStyle(color: Colors.white)),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () {
//             Navigator.of(context).pop();
//           },
//         ),
//       ),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () => initiatePayment(context),
//           style: ElevatedButton.styleFrom(
//             foregroundColor: Colors.white,
//             backgroundColor: const Color(0xFF81C784),
//             padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
//           ),
//           child: const Text('Payer'),
//         ),
//       ),
//     );
//   }
// }
