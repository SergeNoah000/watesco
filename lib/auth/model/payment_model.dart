

class Payment {
  final String amount;
  final String reference;
  final String currency;
  final String email;

  Payment({
    required this.amount,
    required this.reference,
    required this.currency,
    required this.email,
  });

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
        amount: json['amount'],
        reference: json['reference'],
        currency: json['currency'],
        email: json['email']
    );
  }

  Map<String, dynamic>toJson() {
    return{
      'amount': amount,
      'reference': reference,
      'currency': currency,
      'email': email
    };
  }
}