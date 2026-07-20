class User {
  final String uid;
  final String name;
  final int age;
  final String position;
  final String dominantFoot;
  final int level;
  final int xp;
  final int streak;
  final double overallRating;
  final double height;
  final double weight;
  final DateTime createdAt;

  User({
    required this.uid,
    required this.name,
    required this.age,
    required this.position,
    required this.dominantFoot,
    required this.level,
    required this.xp,
    required this.streak,
    required this.overallRating,
    required this.height,
    required this.weight,
    required this.createdAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      uid: json['uid'] as String,
      name: json['name'] as String,
      age: json['age'] as int,
      position: json['position'] as String,
      dominantFoot: json['dominantFoot'] as String,
      level: json['level'] as int,
      xp: json['xp'] as int,
      streak: json['streak'] as int,
      overallRating: (json['overallRating'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      weight: (json['weight'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'age': age,
      'position': position,
      'dominantFoot': dominantFoot,
      'level': level,
      'xp': xp,
      'streak': streak,
      'overallRating': overallRating,
      'height': height,
      'weight': weight,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
