import 'package:fisioapp/models/payment_method_data.dart';

class Pacient {
  final String id;
  final String name;
  final String image;
  final String phone;
  final String email;
  final String address;
  final String city;
  final String state;
  final String zip;
  final String country;
  final String birthDate;
  final String gender;
  final double height;
  final double weight;
  final List<PaymentMethodData> paymentMethods;
  final String? stripeCustomerId;

  Pacient({
    required this.id,
    required this.name,
    required this.image,
    required this.phone,
    required this.email,
    required this.address,
    required this.city,
    required this.state,
    required this.zip,
    required this.country,
    required this.birthDate,
    required this.gender,
    required this.height,
    required this.weight,
    required this.paymentMethods,
    this.stripeCustomerId,
  });

}
