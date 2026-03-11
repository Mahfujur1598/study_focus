import '../../../core/services/db_service.dart';
import '../model/study_session_model.dart';

class PomodoroRepository {
  Future<void> saveSession(StudySessionModel session) async {
    final db = await DbService.database;
    await db.insert('study_sessions', session.toMap());
  }

  Future<List<StudySessionModel>> getTodaySessions() async {
    final db = await DbService.database;

    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    final end = start.add(const Duration(days: 1));

    final result = await db.query(
      'study_sessions',
      where: 'date_time >= ? AND date_time < ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'date_time DESC',
    );

    return result.map((e) => StudySessionModel.fromMap(e)).toList();
  }
}