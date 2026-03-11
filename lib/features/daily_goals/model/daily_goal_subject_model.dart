class DailyGoalSubjectModel {
  final int? id;
  final String date;
  final String subjectName;
  final int targetMinutes;
  final int completedMinutes;
  final bool isCompleted;

  DailyGoalSubjectModel({
    this.id,
    required this.date,
    required this.subjectName,
    required this.targetMinutes,
    required this.completedMinutes,
    required this.isCompleted,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'subject_name': subjectName,
      'target_minutes': targetMinutes,
      'completed_minutes': completedMinutes,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  factory DailyGoalSubjectModel.fromMap(Map<String, dynamic> map) {
    return DailyGoalSubjectModel(
      id: map['id'],
      date: map['date'],
      subjectName: map['subject_name'],
      targetMinutes: map['target_minutes'] ?? 0,
      completedMinutes: map['completed_minutes'] ?? 0,
      isCompleted: (map['is_completed'] ?? 0) == 1,
    );
  }

  DailyGoalSubjectModel copyWith({
    int? id,
    String? date,
    String? subjectName,
    int? targetMinutes,
    int? completedMinutes,
    bool? isCompleted,
  }) {
    return DailyGoalSubjectModel(
      id: id ?? this.id,
      date: date ?? this.date,
      subjectName: subjectName ?? this.subjectName,
      targetMinutes: targetMinutes ?? this.targetMinutes,
      completedMinutes: completedMinutes ?? this.completedMinutes,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}