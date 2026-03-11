import 'dart:async';
import 'package:get/get.dart';
import '../../../core/services/notification_service.dart';
import '../../daily_goals/controller/daily_goal_controller.dart';
import '../model/study_session_model.dart';
import '../repository/pomodoro_repository.dart';

class PomodoroController extends GetxController {
  final PomodoroRepository repository = PomodoroRepository();

  RxInt selectedMinutes = 25.obs;
  RxInt remainingSeconds = (25 * 60).obs;
  RxBool isRunning = false.obs;
  RxInt todayCompletedSessions = 0.obs;
  RxBool isStarted = false.obs;
  RxString selectedSubject = ''.obs;

  Timer? _timer;

  @override
  void onInit() {
    super.onInit();
    remainingSeconds.value = selectedMinutes.value * 60;
    loadTodaySessions();
  }

  String get timeText {
    final minutes = remainingSeconds.value ~/ 60;
    final seconds = remainingSeconds.value % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  double get progressValue {
    final totalSeconds = selectedMinutes.value * 60;
    if (totalSeconds == 0) return 0;
    return remainingSeconds.value / totalSeconds;
  }

  void setSelectedSubject(String subject) {
    selectedSubject.value = subject;
  }

  Future<void> loadTodaySessions() async {
    final sessions = await repository.getTodaySessions();
    todayCompletedSessions.value = sessions.length;
  }

  void setMinutes(int minutes) {
    if (minutes <= 0) return;
    if (isRunning.value) return;

    selectedMinutes.value = minutes;
    remainingSeconds.value = minutes * 60;
  }

  void startTimer() {
    if (isRunning.value) return;

    if (selectedSubject.value.isEmpty) {
      Get.snackbar('Select Subject', 'Please select a subject first');
      return;
    }

    isStarted.value = true;
    isRunning.value = true;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) async {
      if (remainingSeconds.value > 0) {
        remainingSeconds.value--;
      } else {
        timer.cancel();
        isRunning.value = false;
        await completeSession();
      }
    });
  }

  void pauseTimer() {
    _timer?.cancel();
    isRunning.value = false;
  }

  void resetTimer() {
    _timer?.cancel();
    isRunning.value = false;
    isStarted.value = false;
    remainingSeconds.value = 0;
    selectedMinutes.value = 0;
    selectedSubject.value = '';
  }

  Future<void> completeSession() async {
    final session = StudySessionModel(
      focusMinutes: selectedMinutes.value,
      subjectName: selectedSubject.value,
      dateTime: DateTime.now(),
      isCompleted: true,
    );

    await repository.saveSession(session);

    if (Get.isRegistered<DailyGoalController>()) {
      final dailyGoalController = Get.find<DailyGoalController>();
      await dailyGoalController.updatePomodoroForSubject(
        subjectName: session.subjectName,
        focusMinutes: session.focusMinutes,
      );
    }

    await NotificationService.showNotification(
      id: 1,
      title: 'Pomodoro Finished',
      body: '${session.subjectName} session is complete.',
    );

    await loadTodaySessions();
    resetTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}