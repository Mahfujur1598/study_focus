import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/daily_goal_controller.dart';
import '../repository/daily_goal_subject_repository.dart';

class DailyGoalPage extends StatefulWidget {
  const DailyGoalPage({super.key});

  @override
  State<DailyGoalPage> createState() => _DailyGoalPageState();
}

class _DailyGoalPageState extends State<DailyGoalPage> {
  late final DailyGoalController controller;

  final subjectController = TextEditingController();
  final minutesController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (Get.isRegistered<DailyGoalController>()) {
      controller = Get.find<DailyGoalController>();
    } else {
      controller = Get.put(
        DailyGoalController(
          repository: DailyGoalSubjectRepository(),
        ),
      );
    }

    controller.loadTodaySubjects();
  }

  @override
  void dispose() {
    subjectController.dispose();
    minutesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Today Study Plan'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Today\'s Overall Progress',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(value: controller.overallProgress),
              const SizedBox(height: 8),
              Text(
                '${controller.totalCompletedMinutes} / ${controller.totalTargetMinutes} min',
              ),
              const SizedBox(height: 24),

              const Text(
                'Add Subject Goal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: subjectController,
                decoration: const InputDecoration(
                  labelText: 'Subject name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: minutesController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Target minutes',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              Center(
                child: ElevatedButton(
                  onPressed: () async {
                    final name = subjectController.text.trim();
                    final mins = int.tryParse(minutesController.text.trim()) ?? 0;

                    if (name.isEmpty || mins <= 0) {
                      Get.snackbar(
                        'Invalid input',
                        'Enter a valid subject and minutes',
                      );
                      return;
                    }

                    await controller.addSubjectGoal(
                      subjectName: name,
                      targetMinutes: mins,
                    );

                    subjectController.clear();
                    minutesController.clear();

                    Get.snackbar(
                      'Success',
                      'Subject goal added',
                    );
                  },
                  child: const Text('Add Goal'),
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'Today Subjects',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              if (controller.todaySubjects.isEmpty)
                const Text('No subjects added for today')
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: controller.todaySubjects.length,
                  itemBuilder: (context, index) {
                    final item = controller.todaySubjects[index];
                    final progress = item.targetMinutes == 0
                        ? 0.0
                        : (item.completedMinutes / item.targetMinutes)
                        .clamp(0.0, 1.0);

                    final remaining =
                    (item.targetMinutes - item.completedMinutes).clamp(0, item.targetMinutes);

                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    item.subjectName,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () async {
                                    if (item.id != null) {
                                      await controller.deleteGoal(item.id!);
                                    }
                                  },
                                  icon: const Icon(Icons.delete),
                                ),
                              ],
                            ),
                            Text(
                              '${item.completedMinutes} / ${item.targetMinutes} min',
                            ),
                            Text('Remaining: $remaining min'),
                            const SizedBox(height: 8),
                            LinearProgressIndicator(value: progress),
                            const SizedBox(height: 6),
                            Text(
                              item.isCompleted ? 'Completed' : 'In progress',
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        );
      }),
    );
  }
}