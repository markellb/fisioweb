class Muscle {
  final int id;
  final String name;
  final bool isFront;
  final String imageUrlMain;
  final String imageUrlSecondary;

  Muscle({
    required this.id,
    this.name = '',
    this.isFront = false,
    this.imageUrlMain = '',
    this.imageUrlSecondary = '',
  });

  factory Muscle.fromJson(Map<String, dynamic> json) {
    return Muscle(
      id: json['id'] as int,
      name: json['name']?.toString() ?? '',
      isFront: json['is_front'] as bool? ?? false,
      imageUrlMain: json['image_url_main']?.toString() ?? '',
      imageUrlSecondary: json['image_url_secondary']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'is_front': isFront,
      'image_url_main': imageUrlMain,
      'image_url_secondary': imageUrlSecondary,
    };
  }
} 