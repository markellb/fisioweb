import 'package:fisioapp/models/appointment.dart';

class Therapist {
  final String id;
  final String name;
  final String studies;
  final String phone;
  final String email;
  final String address;
  final String city;
  final String state;
  final String zip;
  final String country;
  final String image;
  final String website;
  final double rating;
  final List<String> reviews;
  final List<String> specialties;
  final double price;
  final int yearsExperience;
  final int pacientes;
  final List<Appointment> appointments;
  final String about;

  Therapist({
    required this.id,
    required this.name,
    required this.studies,
    required this.phone,
    required this.email,
    required this.address,
    required this.city,
    required this.state,
    required this.zip,
    required this.country,
    required this.image,
    required this.website,
    required this.rating,
    required this.reviews,
    required this.specialties,
    required this.price,
    required this.yearsExperience,
    required this.pacientes,
    required this.about,
    required this.appointments,
  });
}
