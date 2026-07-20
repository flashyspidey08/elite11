class Progress {
  final String userId;
  final DateTime date;
  final bool completed;
  final int xpEarned;
  final double ballControl;
  final double passing;
  final double dribbling;
  final double speed;
  final double finishing;
  final double overall;

  Progress({
    required this.userId,
    required this.date,
    required this.completed,
    required this.xpEarned,
    required this.ballControl,
    required this.passing,
    required this.dribbling,
    required this.speed,
    required this.finishing,
    required this.overall,
  });

  factory Progress.fromJson(Map<String, dynamic> json) {
    return Progress(
      userId: json['userId'] as String,
      date: DateTime.parse(json['date'] as String),
      completed: json['completed'] as bool,
      xpEarned: json['xpEarned'] as int,
      ballControl: (json['ballControl'] as num).toDouble(),
      passing: (json['passing'] as num).toDouble(),
      dribbling: (json['dribbling'] as num).toDouble(),
      speed: (json['speed'] as num).toDouble(),
      finishing: (json['finishing'] as num).toDouble(),
      overall: (json['overall'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'date': date.toIso8601String(),
      'completed': completed,
      'xpEarned': xpEarned,
      'ballControl': ballControl,
      'passing': passing,
      'dribbling': dribbling,
      'speed': speed,
      'finishing': finishing,
      'overall': overall,
    };
  }
}
