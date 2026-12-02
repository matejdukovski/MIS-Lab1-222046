import "package:flutter/material.dart";
import "../models/exam_model.dart";

class ExamDetailsPage extends StatelessWidget {
  final Exam exam;

  const ExamDetailsPage({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isAvailable = exam.examDate.isAfter(DateTime.now());
    final Duration difference = exam.examDate.difference(DateTime.now());
    final int days = difference.inDays;
    final int hours = difference.inHours.remainder(24);

    final Color? colorTheme = (isAvailable
        ? Theme.of(context).colorScheme.primary
        : Colors.grey);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(exam.courseName),
        centerTitle: true,
      ),

      body: Card(
        margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 18),
        color: Colors.white,
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Text(
                (isAvailable
                    ? "Испитот е достапен"
                    : "Испитот не е достапен"),
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: colorTheme,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(Icons.date_range, color: colorTheme),
                  Text(
                    (isAvailable
                        ? "$days денови $hours часа"
                        : "Испитот е завршен на ${exam.examDate.day}.${exam.examDate.month}.${exam.examDate.year}"),
                    style: TextStyle(fontSize: 20, color: colorTheme),
                  ),
                ],
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Icon(Icons.place, color: colorTheme),
                  Text(
                    exam.rooms.join(', '),
                    style: TextStyle(fontSize: 20, color: colorTheme),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
