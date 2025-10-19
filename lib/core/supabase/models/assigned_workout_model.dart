class AssignedWorkoutModel {
  final int id;
  final String therapistId;
  final String? patientId;
  final int workoutId;
  final bool? isCyclic;
  final List<String>? workoutCyclicDays;
  final List<DateTime>? workoutDays;
  final DateTime? endDay;
  final DateTime createdAt;

  const AssignedWorkoutModel({
    required this.id,
    required this.therapistId,
    this.patientId,
    required this.workoutId,
    this.isCyclic,
    this.workoutCyclicDays,
    this.workoutDays,
    this.endDay,
    required this.createdAt,
  });

  factory AssignedWorkoutModel.fromJson(Map<String, dynamic> json) {
    return AssignedWorkoutModel(
      id: json['id'] as int,
      therapistId: json['therapist_id'] as String,
      patientId: json['patient_id'] as String?,
      workoutId: json['workout_id'] as int,
      isCyclic: json['is_cyclic'] as bool?,
      workoutCyclicDays: json['workout_cyclic_days'] != null 
          ? List<String>.from(json['workout_cyclic_days'] as List)
          : null,
      workoutDays: json['workout_days'] != null 
          ? (json['workout_days'] as List).map((date) => DateTime.parse(date as String)).toList()
          : null,
      endDay: json['end_day'] != null 
          ? DateTime.parse(json['end_day'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'therapist_id': therapistId,
      'patient_id': patientId,
      'workout_id': workoutId,
      'is_cyclic': isCyclic,
      'workout_cyclic_days': workoutCyclicDays,
      'workout_days': workoutDays?.map((date) => date.toIso8601String()).toList(),
      'end_day': endDay?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  AssignedWorkoutModel copyWith({
    int? id,
    String? therapistId,
    String? patientId,
    int? workoutId,
    bool? isCyclic,
    List<String>? workoutCyclicDays,
    List<DateTime>? workoutDays,
    DateTime? endDay,
    DateTime? createdAt,
  }) {
    return AssignedWorkoutModel(
      id: id ?? this.id,
      therapistId: therapistId ?? this.therapistId,
      patientId: patientId ?? this.patientId,
      workoutId: workoutId ?? this.workoutId,
      isCyclic: isCyclic ?? this.isCyclic,
      workoutCyclicDays: workoutCyclicDays ?? this.workoutCyclicDays,
      workoutDays: workoutDays ?? this.workoutDays,
      endDay: endDay ?? this.endDay,
      createdAt: createdAt ?? this.createdAt,
    );
  }
} 