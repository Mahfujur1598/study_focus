import 'package:study_timer/core/services/db_service.dart';

import '../model/exam_model.dart';

class ExamRepository {
  Future<void> addExam(ExamModel exam) async {
    final db = await DbService.database;
    await db.insert('exams', exam.toMap());
  }

  Future<List<ExamModel>> getAllExams() async {
    final db = await DbService.database;
    final result = await db.query('exams', orderBy: 'exam_date_time ASC');

    return result.map((e) => ExamModel.fromMap(e)).toList();
  }

  Future<void> deleteExam(int id) async {
    final db = await DbService.database;
    await db.delete('exams', where: 'id = ?', whereArgs: [id]);
  }
}
