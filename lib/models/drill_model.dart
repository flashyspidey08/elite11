class Drill {
  final String id;
  final String name;
  final String category; // Ball Mastery, Passing, Dribbling, Speed, Finishing
  final String description;
  final int duration; // in seconds
  final int reps;
  final String videoUrl;
  final List<String> instructions;
  final int difficulty; // 1-5
  final int xpReward;

  Drill({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.duration,
    required this.reps,
    required this.videoUrl,
    required this.instructions,
    required this.difficulty,
    required this.xpReward,
  });

  factory Drill.fromJson(Map<String, dynamic> json) {
    return Drill(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      duration: json['duration'] as int,
      reps: json['reps'] as int,
      videoUrl: json['videoUrl'] as String,
      instructions: List<String>.from(json['instructions'] as List),
      difficulty: json['difficulty'] as int,
      xpReward: json['xpReward'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'description': description,
      'duration': duration,
      'reps': reps,
      'videoUrl': videoUrl,
      'instructions': instructions,
      'difficulty': difficulty,
      'xpReward': xpReward,
    };
  }
}
