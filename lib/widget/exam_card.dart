import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../screens/exam_details.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    var colorCard = exam.examDate.isBefore(DateTime.now())
        ? Colors.grey
        : Theme.of(context).colorScheme.primary;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Material(
        color: exam.examDate.isBefore(DateTime.now())
            ? Colors.transparent
            : Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => ExamDetailsPage(exam: exam)),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      exam.courseName,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorCard,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(Icons.date_range_rounded, color: colorCard),
                        Text(
                          "${exam.examDate.day}.${exam.examDate.month}.${exam.examDate.year}",
                          style: TextStyle(fontSize: 14, color: colorCard),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.place, color: colorCard),
                    Text(
                      exam.rooms.join(', '),
                      style: TextStyle(fontSize: 14, color: colorCard),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
