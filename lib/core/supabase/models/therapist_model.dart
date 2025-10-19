class TherapistModel {
  final String id;
  final String? authId;
  final String name;
  final String lastName;
  final String studies;
  final String phone;
  final String email;
  final String? address;
  final String? city;
  final String? state;
  final String? country;
  final String? postalCode;
  final String? profileImage;
  final String? about;
  final int? yearsOfExperience;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TherapistModel({
    required this.id,
    this.authId,
    required this.name,
    required this.lastName,
    required this.studies,
    required this.email,
    required this.phone,
    this.address,
    this.city,
    this.state,
    this.country,
    this.postalCode,
    this.profileImage,
    this.about,
    this.yearsOfExperience,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TherapistModel.fromJson(Map<String, dynamic> json) {
    return TherapistModel(
      id: json['id'] as String,
      authId: json['auth_id'] as String?,
      name: json['name'] as String,
      lastName: json['lastname'] as String,
      studies: json['studies'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      address: json['address'] as String?,
      city: json['city'] as String?,
      state: json['state'] as String?,
      country: json['country'] as String?,
      postalCode: json['postal_code'] as String?,
      profileImage: json['profile_image'] as String?,
      about: json['about'] as String?,
      yearsOfExperience: json['years_experience'] as int?,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'auth_id': authId,
      'name': name,
      'lastname': lastName,
      'studies': studies,
      'email': email,
      'phone': phone,
      'address': address,
      'city': city,
      'state': state,
      'country': country,
      'postal_code': postalCode,
      'profile_image': profileImage,
      'about': about,
      'years_experience': yearsOfExperience,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  TherapistModel copyWith({
    String? id,
    String? authId,
    String? name,
    String? lastName,
    String? studies,
    String? email,
    String? phone,
    String? address,
    String? city,
    String? state,
    String? country,
    String? postalCode,
    String? profileImage,
    String? about,
    int? yearsOfExperience,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TherapistModel(
      id: id ?? this.id,
      authId: authId ?? this.authId,
      name: name ?? this.name,
      lastName: lastName ?? this.lastName,
      studies: studies ?? this.studies,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      country: country ?? this.country,
      postalCode: postalCode ?? this.postalCode,
      profileImage: profileImage ?? this.profileImage,
      about: about ?? this.about,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
} 