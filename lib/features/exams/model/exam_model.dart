
class ExamModel {
  final int? id;
  final String title;
  final DateTime examDateTime;

  ExamModel({
    this.id,
    required this.title,
    required this.examDateTime
});

  Map<String, dynamic> toMap() {
    return {
      'id' : id,
      'title' : title,
      'exam_date_time' : examDateTime.toIso8601String()
    };
  }

  factory ExamModel.fromMap(Map<String, dynamic> map) {
    return ExamModel(
      id: map['id'],
      title: map['title'],
      examDateTime: DateTime.parse(map['exam_date_time'])
    );
  }
}

