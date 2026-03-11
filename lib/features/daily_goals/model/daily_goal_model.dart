class DailyGoalModel {
  final int? id;
  final String date; // yyyy-MM-dd
  final int targetMinutes;
  final int completedMinutes;
  final int targetSessions;
  final int completedSessions;
  final bool isCompleted;

  DailyGoalModel({
    this.id,
    required this.date,
    required this.targetMinutes,
    required this.completedMinutes,
    required this.targetSessions,
    required this.completedSessions,
    required this.isCompleted,
  });

  DailyGoalModel copyWith({
    int? id,
    String? date,
    int? targetMinutes,
    int? completedMinutes,
    int? targetSessions,
    int? completedSessions,
    bool? isCompleted,
  }) {
    return DailyGoalModel(
      id: id ?? this.id,
      date: date ?? this.date,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      completedMinutes: completedMinutes ?? this.completedMinutes,
      targetSessions: targetSessions ?? this.targetSessions,
      completedSessions: completedSessions ?? this.completedSessions,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'target_minutes': targetMinutes,
      'completed_minutes': completedMinutes,
      'target_sessions': targetSessions,
      'completed_sessions': completedSessions,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  factory DailyGoalModel.fromMap(Map<String, dynamic> map) {
    return DailyGoalModel(
      id: map['id'],
      date: map['date'],
      targetMinutes: map['target_minutes'] ?? 0,
      completedMinutes: map['completed_minutes'] ?? 0,
      targetSessions: map['target_sessions'] ?? 0,
      completedSessions: map['completed_sessions'] ?? 0,
      isCompleted: (map['is_completed'] ?? 0) == 1,
    );
  }
}