import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_colors.dart';
import '../controller/exam_controller.dart';

class ExamPage extends GetView<ExamController> {
  const ExamPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ExamController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam Countdown'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExamDialog(context, controller),
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        if (controller.exams.isEmpty) {
          return const Center(
            child: Text('No exams added yet'),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.exams.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final _ = controller.currentTick.value;
            final exam = controller.exams[index];
            final countdown = controller.getCountdownText(exam.examDateTime);

            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    blurRadius: 8,
                    color: Colors.black12,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exam.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '${exam.examDateTime.day}/${exam.examDateTime.month}/${exam.examDateTime.year}',
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formatTime(exam.examDateTime),
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 8),

                        Obx((){
                          controller.currentTick.value;
                          final updatedCountdown = controller.getCountdownText(exam.examDateTime);

                        return Text(
                          updatedCountdown,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                              fontSize: 16,
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      if (exam.id != null) {
                        controller.deleteExam(exam.id!);
                      }
                    },
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  void _showAddExamDialog(BuildContext context, ExamController controller) {
    DateTime? selectedDate;
    TimeOfDay? selectedTime;

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('Add Exam'),
          content: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: controller.titleController,
                      decoration: const InputDecoration(
                        hintText: 'Enter exam title',
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate:
                          DateTime.now().subtract(const Duration(days: 365)),
                          lastDate: DateTime(2100),
                        );

                        if (pickedDate != null) {
                          selectedDate = pickedDate;
                          setState(() {});
                        }
                      },
                      child: const Text('Select Date'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      selectedDate == null
                          ? 'No date selected'
                          : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        final pickedTime = await showTimePicker(
                          context: context,
                          initialTime: TimeOfDay.now(),
                        );

                        if (pickedTime != null) {
                          selectedTime = pickedTime;
                          setState(() {});
                        }
                      },
                      child: const Text('Select Time'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      selectedTime == null
                          ? 'No time selected'
                          : selectedTime!.format(context),
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                controller.titleController.clear();
                Get.back();
              },
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (selectedDate != null && selectedTime != null) {
                  final examDateTime = DateTime(
                    selectedDate!.year,
                    selectedDate!.month,
                    selectedDate!.day,
                    selectedTime!.hour,
                    selectedTime!.minute,
                  );

                  await controller.addExam(
                    title: controller.titleController.text,
                    examDateTime: examDateTime,
                  );

                  Get.back();
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour == 0
        ? 12
        : dateTime.hour > 12
        ? dateTime.hour - 12
        : dateTime.hour;

    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = dateTime.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }
}