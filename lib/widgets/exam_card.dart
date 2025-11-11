import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_details_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  bool get isPastExam => exam.dateTime.isBefore(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isPastExam ? Colors.grey.shade300 : Colors.white,
      margin: EdgeInsets.all(10),
      elevation: 4,
      child: ListTile(
        title: Text(
          exam.subject,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.calendar_today, size: 18),
                SizedBox(width: 5),
                Text(
                  "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year} "
                  " - ${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
                ),
              ],
            ),
            Row(
              children: [
                Icon(Icons.location_on, size: 18),
                SizedBox(width: 5),
                Text(exam.rooms.join(", ")),
              ],
            ),
          ],
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ExamDetailsScreen(exam: exam),
            ),
          );
        },
      ),
    );
  }
}