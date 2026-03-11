import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/exam_model.dart';
import '../repository/exam_repository.dart';

class ExamController extends GetxController {
  final ExamRepository repository = ExamRepository();

  RxList<ExamModel> exams = <ExamModel>[].obs;
  RxBool isLoading = false.obs;
  RxInt currentTick = 0.obs;

  final TextEditingController titleController = TextEditingController();

  Timer? _countdownTimer;

  @override
  void onInit() {
    super.onInit();
    loadExams();
    _startLiveTimer();
  }

  void _startLiveTimer() {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      currentTick.value++;

    });
  }

  Future<void> loadExams() async {
    isLoading.value = true;
    exams.value = await repository.getAllExams();
    isLoading.value = false;
  }

  Future<void> addExam({
    required String title,
    required DateTime examDateTime,
  }) async {
    if (title.trim().isEmpty) return;

    final exam = ExamModel(
      title: title.trim(),
      examDateTime: examDateTime,
    );

    await repository.addExam(exam);
    titleController.clear();
    await loadExams();
  }

  Future<void> deleteExam(int id) async {
    await repository.deleteExam(id);
    await loadExams();
  }

  bool isSameDate(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  String getCountdownText(DateTime examDateTime) {
    final now = DateTime.now();

    if (isSameDate(now, examDateTime)) {
      final diff = examDateTime.difference(now);

      if (diff.inSeconds <= 0) {
        return 'Exam started';
      }

      final hours = diff.inHours;
      final minutes = diff.inMinutes % 60;
      final seconds = diff.inSeconds % 60;

      return '${hours.toString().padLeft(2, '0')}:'
          '${minutes.toString().padLeft(2, '0')}:'
          '${seconds.toString().padLeft(2, '0')}';
    }

    final today = DateTime(now.year, now.month, now.day);
    final targetDate = DateTime(
      examDateTime.year,
      examDateTime.month,
      examDateTime.day,
    );

    final daysLeft = targetDate.difference(today).inDays;

    if (daysLeft > 0) {
      return '$daysLeft days left';
    } else if (daysLeft == 0) {
      return 'Today';
    } else {
      return 'Expired';
    }
  }

  @override
  void onClose() {
    _countdownTimer?.cancel();
    titleController.dispose();
    super.onClose();
  }
}