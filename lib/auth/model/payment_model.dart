
class PaymentModel {
  final String? id;
  final double? amount;
  final String ? phone;
  final String ? desphone;
  final String ? selectedPayment;
  final String ? date;

  PaymentModel({
    this.id,
    required this.amount,
    required this.phone,
    required this.desphone,
    required this.selectedPayment,
    required this.date
  });

  toJson() {
    return {
      "Mode de paiement": selectedPayment,
      "Numero de Telephone": phone,
      "Numero du destinataire": desphone,
      "Montant": amount,
      "Date" : date,
    };
  }
}