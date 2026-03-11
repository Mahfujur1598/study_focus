import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/routes/app_routes.dart';
import '../../daily_goals/controller/daily_goal_controller.dart';
import '../controller/pomodoro_controller.dart';

class PomodoroPage extends StatelessWidget {
  const PomodoroPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PomodoroController());

    final dailyGoalController = Get.find<DailyGoalController>();
    final minuteController = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.appName)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child:  Obx(() =>

          Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        blurRadius: 10,
                        color: Colors.black12,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    children: [
                      const Text(
                        'Focus Session',
                        style: TextStyle(
                          fontSize: 20,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      SizedBox(height: 16),

                      Obx(() {
                        return DropdownButton<String>(
                          value: controller.selectedSubject.value.isEmpty
                              ? null
                              : controller.selectedSubject.value,
                          hint: const Text('Select Subject'),
                          isExpanded: true,
                          items: dailyGoalController.todaySubjects.map((item) {
                            return DropdownMenuItem<String>(
                              value: item.subjectName,
                              child: Text(item.subjectName),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null) {
                              controller.setSelectedSubject(value);
                            }
                          },
                        );
                      }),

                      SizedBox(height: 16),

                      Obx(() {
                        if (controller.isStarted.value) {
                          return const SizedBox();
                        }

                        return Row(
                          children: [
                            Expanded(
                              child: TextField(
                                autofocus: false,
                                controller: minuteController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Enter your minute...',
                                  hintStyle: const TextStyle(
                                    color: Colors.black45,
                                  ),

                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(color: Colors.grey.shade300)
                                  ),

                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(30),
                                    borderSide: BorderSide(color: Colors.blue,
                                    width: 3
                                    )
                                  )

                                ),
                              ),
                            ),



                            const SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: () {
                                final minute = int.tryParse(
                                  minuteController.text,
                                );
                                if (minute != null) {
                                  controller.setMinutes(minute);
                                  minuteController.clear();
                                  FocusScope.of(context).unfocus();
                                }
                              },
                              child: const Text('Set'),
                            ),
                          ],
                        );
                      }),

                      const SizedBox(height: 16),

                      SizedBox(
                        height: 180,
                        width: 180,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              height: 180,
                              width: 180,
                              child: CircularProgressIndicator(
                                value: controller.progressValue,
                                strokeWidth: 10,
                                backgroundColor: Colors.grey.shade300,
                              ),
                            ),
                            Text(
                              controller.timeText,
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        alignment: WrapAlignment.center,
                        children: [
                          ElevatedButton(
                            onPressed: controller.startTimer,
                            child: const Text(AppStrings.start),
                          ),
                          ElevatedButton(
                            onPressed: controller.pauseTimer,
                            child: const Text(AppStrings.pause),
                          ),
                          ElevatedButton(
                            onPressed: controller.resetTimer,
                            child: const Text(AppStrings.reset),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                Obx(() => Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.card,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Today Summary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 12),

                      Text(
                        'Current session: ${controller.selectedMinutes.value} min',
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Completed sessions: ${controller.todayCompletedSessions.value}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.statistics);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.bar_chart),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.exams);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.timer),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(
                            width: 15,
                          ),

                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed(AppRoutes.dailyGoals);
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.next_plan),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                )
              ],
            ),
          ),
          ),
        ),
      );

  }
}
