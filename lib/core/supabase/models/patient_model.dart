class PatientModel {
  final String id;
  final String? authId;
  final String name;
  final String lastName;
  final String email;
  final String phone;
  final String? profileImage;
  final String? address;
  final String? city;
  final String? state;
  final String? postalCode;
  final String? country;
  final DateTime? birthDate;
  final String? gender;
  final double? height;
  final double? weight;
  final String? stripeCustomerId;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PatientModel({
    required this.id,
    this.authId,
    required this.name,
    required this.lastName,
    required this.email,
    required this.phone,
    this.profileImage,
    this.address,
    this.city,
    this.state,
    this.postalCode,
    this.country,
    this.birthDate,
    this.gender,
    this.height,
    this.weight,
    this.stripeCustomerId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'] as String,
      authId: json['auth_id'] as String?,
      name: json['name'] as String,
      lastName: json['last_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      postalCode: json['postal_code'] as String?,
      birthDate: json['birth_date'] != null 
          ? DateTime.tryParse(json['birth_date'] as String)
          : null,
      gender: json['gender'] as String?,
      height: json['height'] != null ? (json['height'] as num).toDouble() : null,
      weight: json['weight'] != null ? (json['weight'] as num).toDouble() : null,
      stripeCustomerId: json['stripe_customer_id'] as String?,
      profileImage: json['profile_image'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auth_id': authId,
      'name': name,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'profile_image': profileImage,
      'address': address,
      'city': city,
      'state': state,
      'postal_code': postalCode,
      'country': country,
      'birth_date': birthDate?.toIso8601String(),
      'gender': gender,
      'height': height,
      'weight': weight,
      'stripe_customer_id': stripeCustomerId,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  PatientModel copyWith({
    String? id,
    String? authId,
    String? name,
    String? lastName,
    String? email,
    String? phone,
    String? profileImage,
    String? address,
    String? city,
    String? state,
    String? postalCode,
    String? country,
    DateTime? birthDate,
    String? gender,
    double? height,
    double? weight,
    String? stripeCustomerId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PatientModel(
      id: id ?? this.id,
      authId: authId ?? this.authId,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      stripeCustomerId: stripeCustomerId ?? this.stripeCustomerId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 