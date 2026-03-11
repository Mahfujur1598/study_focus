import 'package:get/get.dart';
import '../model/daily_goal_subject_model.dart';
import '../repository/daily_goal_subject_repository.dart';

class DailyGoalController extends GetxController {
  final DailyGoalSubjectRepository repository;

  DailyGoalController({required this.repository});

  RxBool isLoading = false.obs;
  RxList<DailyGoalSubjectModel> todaySubjects = <DailyGoalSubjectModel>[].obs;

  String get todayDate {
    final now = DateTime.now();
    return "${now.year.toString().padLeft(4, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.day.toString().padLeft(2, '0')}";
  }

  Future<void> loadTodaySubjects() async {
    isLoading.value = true;
    todaySubjects.value = await repository.getGoalsByDate(todayDate);
    isLoading.value = false;
  }

  Future<void> addSubjectGoal({
    required String subjectName,
    required int targetMinutes,
  }) async {
    final goal = DailyGoalSubjectModel(
      date: todayDate,
      subjectName: subjectName,
      targetMinutes: targetMinutes,
      completedMinutes: 0,
      isCompleted: false,
    );

    await repository.insertOrUpdateSubjectGoal(goal);
    await loadTodaySubjects();
  }

  Future<void> updatePomodoroForSubject({
    required String subjectName,
    required int focusMinutes,
  }) async {
    await repository.updateSubjectProgress(
      date: todayDate,
      subjectName: subjectName,
      addedMinutes: focusMinutes,
    );
    await loadTodaySubjects();
  }

  Future<void> deleteGoal(int id) async {
    await repository.deleteSubjectGoal(id);
    await loadTodaySubjects();
  }

  int get totalTargetMinutes {
    return todaySubjects.fold(0, (sum, item) => sum + item.targetMinutes);
  }

  int get totalCompletedMinutes {
    return todaySubjects.fold(0, (sum, item) => sum + item.completedMinutes);
  }

  double get overallProgress {
    if (totalTargetMinutes == 0) return 0.0;
    return (totalCompletedMinutes / totalTargetMinutes).clamp(0.0, 1.0);
  }
}