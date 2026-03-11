import 'package:sqflite/sqflite.dart';
import '../../../core/services/db_service.dart';
import '../model/daily_goal_subject_model.dart';

class DailyGoalSubjectRepository {
  Future<void> insertOrUpdateSubjectGoal(DailyGoalSubjectModel goal) async {
    final db = await DbService.database;
    await db.insert(
      'daily_goal_subjects',
      goal.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<DailyGoalSubjectModel>> getGoalsByDate(String date) async {
    final db = await DbService.database;
    final result = await db.query(
      'daily_goal_subjects',
      where: 'date = ?',
      whereArgs: [date],
      orderBy: 'id ASC',
    );

    return result.map((e) => DailyGoalSubjectModel.fromMap(e)).toList();
  }

  Future<void> updateSubjectProgress({
    required String date,
    required String subjectName,
    required int addedMinutes,
  }) async {
    final db = await DbService.database;

    final result = await db.query(
      'daily_goal_subjects',
      where: 'date = ? AND subject_name = ?',
      whereArgs: [date, subjectName],
      limit: 1,
    );

    if (result.isEmpty) return;

    final goal = DailyGoalSubjectModel.fromMap(result.first);
    final newCompleted = goal.completedMinutes + addedMinutes;
    final done = newCompleted >= goal.targetMinutes;

    await db.update(
      'daily_goal_subjects',
      {
        'completed_minutes': newCompleted,
        'is_completed': done ? 1 : 0,
      },
      where: 'date = ? AND subject_name = ?',
      whereArgs: [date, subjectName],
    );
  }

  Future<void> deleteSubjectGoal(int id) async {
    final db = await DbService.database;
    await db.delete(
      'daily_goal_subjects',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}