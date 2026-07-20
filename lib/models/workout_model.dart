class Workout {
  final String id;
  final String title;
  final List<WorkoutDrill> drills;
  final int totalDuration; // in minutes
  final int difficulty;
  final int level; // Beginner, Academy, Competitive, Semi-Pro, Elite
  final String position; // Position-specific

  Workout({
    required this.id,
    required this.title,
    required this.drills,
    required this.totalDuration,
    required this.difficulty,
    required this.level,
    required this.position,
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    return Workout(
      id: json['id'] as String,
      title: json['title'] as String,
      drills: (json['drills'] as List).map((d) => WorkoutDrill.fromJson(d)).toList(),
      totalDuration: json['totalDuration'] as int,
      difficulty: json['difficulty'] as int,
      level: json['level'] as int,
      position: json['position'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'drills': drills.map((d) => d.toJson()).toList(),
      'totalDuration': totalDuration,
      'difficulty': difficulty,
      'level': level,
      'position': position,
    };
  }
}

class WorkoutDrill {
  final String drillId;
  final int order;
  final int duration; // in minutes

  WorkoutDrill({
    required this.drillId,
    required this.order,
    required this.duration,
  });

  factory WorkoutDrill.fromJson(Map<String, dynamic> json) {
    return WorkoutDrill(
      drillId: json['drillId'] as String,
      order: json['order'] as int,
      duration: json['duration'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'drillId': drillId,
      'order': order,
      'duration': duration,
    };
  }
}
