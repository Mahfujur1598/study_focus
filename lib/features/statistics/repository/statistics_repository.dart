import 'package:intl/intl.dart';
import '../../../core/services/db_service.dart';
import '../model/daily_study_stat_model.dart';

class StatisticsRepository {
  Future<int> getTodayFocusMinutes() async {
    final db = await DbService.database;
    final sessions = await db.query('study_sessions');

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    int totalMinutes = 0;

    for (final session in sessions) {
      final dateTime = DateTime.parse(session['date_time'] as String);
      final sessionDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
      final isCompleted = (session['is_completed'] as int) == 1;

      if (sessionDate == today && isCompleted) {
        totalMinutes += session['focus_minutes'] as int;
      }
    }

    return totalMinutes;
  }

  Future<int> getTodayCompletedSessions() async {
    final db = await DbService.database;
    final sessions = await db.query('study_sessions');

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    int totalSessions = 0;

    for (final session in sessions) {
      final dateTime = DateTime.parse(session['date_time'] as String);
      final sessionDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
      final isCompleted = (session['is_completed'] as int) == 1;

      if (sessionDate == today && isCompleted) {
        totalSessions++;
      }
    }

    return totalSessions;
  }

  Future<List<DailyStudyStatModel>> getLast7DaysStats() async {
    final db = await DbService.database;
    final sessions = await db.query('study_sessions');

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final List<DailyStudyStatModel> stats = [];

    for (int i = 6; i >= 0; i--) {
      final targetDate = today.subtract(Duration(days: i));

      int totalMinutes = 0;
      int totalSessions = 0;

      for (final session in sessions) {
        final dateTime = DateTime.parse(session['date_time'] as String);
        final sessionDate = DateTime(dateTime.year, dateTime.month, dateTime.day);
        final isCompleted = (session['is_completed'] as int) == 1;

        if (sessionDate == targetDate && isCompleted) {
          totalMinutes += session['focus_minutes'] as int;
          totalSessions++;
        }
      }

      stats.add(
        DailyStudyStatModel(
          dayLabel: DateFormat('E').format(targetDate), // Mon, Tue, Wed...
          totalMinutes: totalMinutes,
          totalSessions: totalSessions,
        ),
      );
    }

    return stats;
  }
}