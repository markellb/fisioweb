class SpecialtyModel {
  final String id;
  final String name;

  const SpecialtyModel({
    required this.id,
    required this.name,
  });

  factory SpecialtyModel.fromJson(Map<String, dynamic> json) {
    return SpecialtyModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }

  SpecialtyModel copyWith({
    String? id,
    String? name,
  }) {
    return SpecialtyModel(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
} 