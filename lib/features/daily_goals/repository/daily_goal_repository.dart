import 'package:sqflite/sqflite.dart';
import '../model/daily_goal_model.dart';
import '../../../core/services/db_service.dart';

class DailyGoalRepository {
  Future<void> insertOrUpdateGoal(DailyGoalModel goal) async {
    final db = await DbService.database;
    await db.insert(
      'daily_goals',
      goal.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<DailyGoalModel?> getGoalByDate(String date) async {
    final db = await DbService.database;
    final result = await db.query(
      'daily_goals',
      where: 'date = ?',
      whereArgs: [date],
      limit: 1,
    );

    if (result.isEmpty) return null;
    return DailyGoalModel.fromMap(result.first);
  }

  Future<void> updateProgress({
    required String date,
    required int addedMinutes,
    required int addedSessions,
  }) async {
    final db = await DbService.database;
    final goal = await getGoalByDate(date);

    if (goal == null) {
      await insertOrUpdateGoal(DailyGoalModel(
        date: date,
        targetMinutes: 0,
        completedMinutes: addedMinutes,
        targetSessions: 0,
        completedSessions: addedSessions,
        isCompleted: false,
      ));
      return;
    }

    final int newCompletedMinutes = goal.completedMinutes + addedMinutes;
    final int newCompletedSessions = goal.completedSessions + addedSessions;

    bool isDone = (goal.targetMinutes > 0 && newCompletedMinutes >= goal.targetMinutes) ||
        (goal.targetSessions > 0 && newCompletedSessions >= goal.targetSessions);

    await db.update(
      'daily_goals',
      {
        'completed_minutes': newCompletedMinutes,
        'completed_sessions': newCompletedSessions,
        'is_completed': isDone ? 1 : 0,
      },
      where: 'date = ?',
      whereArgs: [date],
    );
  }

  Future<List<DailyGoalModel>> getAllGoals() async {
    final db = await DbService.database;
    final result = await db.query('daily_goals', orderBy: 'date DESC');
    return result.map((e) => DailyGoalModel.fromMap(e)).toList();
  }
}