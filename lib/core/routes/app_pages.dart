import 'package:get/get.dart';
import '../../features/daily_goals/view/daily_goal_page.dart';
import '../../features/exams/view/exam_page.dart';
import '../../features/pomodoro/view/pomodoro_page.dart';
import '../../features/statistics/view/statistics_page.dart';
import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.pomodoro,
      page: () => const PomodoroPage(),
    ),
    GetPage(
      name: AppRoutes.statistics,
      page: () => const StatisticsPage(),
    ),
    GetPage(
      name: AppRoutes.exams,
      page: () => const ExamPage(),
    ),
    GetPage(
        name: AppRoutes.dailyGoals,
        page: () => const DailyGoalPage(),
    )
  ];
}