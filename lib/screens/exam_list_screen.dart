import 'package:flutter/material.dart';
import '../data/exam_data.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  final String indexNumber = "213149";

  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    examList.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: Text("Распоред за испити - $indexNumber"),
        backgroundColor: Colors.blue,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: examList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12, 
            mainAxisSpacing: 12, 
            childAspectRatio: 5.0,
          ),
          itemBuilder: (context, index) {
            return ExamCard(exam: examList[index]);
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        color: Colors.blue.shade50,
        child: Text(
          "Вкупно испити: ${examList.length}",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
