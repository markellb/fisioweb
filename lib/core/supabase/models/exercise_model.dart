class ExerciseModel {
  final int id;
  final String wgerId;
  final List<String>? categories;
  final List<String>? equipment;
  final String? description;
  final List<String>? primaryMuscle;
  final List<String>? secondaryMuscle;
  final List<String>? imageUrl;
  final List<String>? gifUrl;
  final List<String>? videoUrl;
  final DateTime createdAt;

  const ExerciseModel({
    required this.id,
    required this.wgerId,
    this.categories,
    this.equipment,
    this.description,
    this.primaryMuscle,
    this.secondaryMuscle,
    this.imageUrl,
    this.gifUrl,
    this.videoUrl,
    required this.createdAt,
  });

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as int,
      wgerId: json['wger_id'] as String,
      categories: json['categories'] != null 
          ? List<String>.from(json['categories'] as List)
          : null,
      equipment: json['equipment'] != null 
          ? List<String>.from(json['equipment'] as List)
          : null,
      description: json['description'] as String?,
      primaryMuscle: json['primary_muscle'] != null 
          ? List<String>.from(json['primary_muscle'] as List)
          : null,
      secondaryMuscle: json['secondary_muscle'] != null 
          ? List<String>.from(json['secondary_muscle'] as List)
          : null,
      imageUrl: json['image_url'] != null 
          ? List<String>.from(json['image_url'] as List)
          : null,
      gifUrl: json['gif_url'] != null 
          ? List<String>.from(json['gif_url'] as List)
          : null,
      videoUrl: json['video_url'] != null 
          ? List<String>.from(json['video_url'] as List)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'wger_id': wgerId,
      'categories': categories,
      'equipment': equipment,
      'description': description,
      'primary_muscle': primaryMuscle,
      'secondary_muscle': secondaryMuscle,
      'image_url': imageUrl,
      'gif_url': gifUrl,
      'video_url': videoUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }

  ExerciseModel copyWith({
    int? id,
    String? wgerId,
    List<String>? categories,
    List<String>? equipment,
    String? description,
    List<String>? primaryMuscle,
    List<String>? secondaryMuscle,
    List<String>? imageUrl,
    List<String>? gifUrl,
    List<String>? videoUrl,
    DateTime? createdAt,
  }) {
    return ExerciseModel(
      id: id ?? this.id,
      wgerId: wgerId ?? this.wgerId,
      categories: categories ?? this.categories,
      equipment: equipment ?? this.equipment,
      description: description ?? this.description,
      primaryMuscle: primaryMuscle ?? this.primaryMuscle,
      secondaryMuscle: secondaryMuscle ?? this.secondaryMuscle,
      imageUrl: imageUrl ?? this.imageUrl,
      gifUrl: gifUrl ?? this.gifUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      createdAt: createdAt ?? this.createdAt,
    );
  }
} 