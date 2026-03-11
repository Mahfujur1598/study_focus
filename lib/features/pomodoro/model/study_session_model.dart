class StudySessionModel {
  final int? id;
  final int focusMinutes;
  final String subjectName;
  final DateTime dateTime;
  final bool isCompleted;

  StudySessionModel({
    this.id,
    required this.focusMinutes,
    required this.subjectName,
    required this.dateTime,
    required this.isCompleted,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'focus_minutes': focusMinutes,
      'subject_name': subjectName,
      'date_time': dateTime.toIso8601String(),
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  factory StudySessionModel.fromMap(Map<String, dynamic> map) {
    return StudySessionModel(
      id: map['id'],
      focusMinutes: map['focus_minutes'] ?? 0,
      subjectName: map['subject_name'] ?? '',
      dateTime: DateTime.parse(map['date_time']),
      isCompleted: (map['is_completed'] ?? 0) == 1,
    );
  }
}