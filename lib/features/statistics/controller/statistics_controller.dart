import 'package:get/get.dart';
import '../model/daily_study_stat_model.dart';
import '../repository/statistics_repository.dart';

class StatisticsController extends GetxController {
  final StatisticsRepository repository = StatisticsRepository();

  RxInt todayFocusMinutes = 0.obs;
  RxInt todayCompletedSessions = 0.obs;
  RxList<DailyStudyStatModel> weeklyStats = <DailyStudyStatModel>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadStatistics();
  }

  Future<void> loadStatistics() async {
    isLoading.value = true;

    todayFocusMinutes.value = await repository.getTodayFocusMinutes();
    todayCompletedSessions.value = await repository.getTodayCompletedSessions();
    weeklyStats.value = await repository.getLast7DaysStats();

    isLoading.value = false;
  }
}