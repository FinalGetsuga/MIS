import 'package:flutter/material.dart';
import '../models/exam_model.dart';
import '../widgets/exam_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Exam> exams = [
    Exam(id: 0, subject: 'Мобилни информациски системи', dateTime: DateTime(2025, 12, 2, 9, 0), classrooms: ['200АБ', '215','138']),
    Exam(id: 1, subject: 'Бази на податоци', dateTime: DateTime(2025, 11, 1, 10, 0), classrooms: ['Б2.2', 'Б3.2']),
    Exam(id: 2, subject: 'Калкулус', dateTime: DateTime(2025, 12, 3, 9, 30), classrooms: ['223', '117']),
    Exam(id: 3, subject: 'Структурно програмирање', dateTime: DateTime(2025, 12, 4, 8, 30), classrooms: ['203', '117', '205']),
    Exam(id: 4, subject: 'Основи на роботика', dateTime: DateTime(2025, 12, 5, 11, 0), classrooms: ['200АБ', '215','138', '200A']),
    Exam(id: 5, subject: 'Дискретна математика', dateTime: DateTime(2025, 12, 6, 13, 0), classrooms: ['F1', 'F2']),
    Exam(id: 6, subject: 'Интернет технологии', dateTime: DateTime(2025, 12, 7, 9, 0), classrooms: ['G1']),
    Exam(id: 7, subject: 'Веб програмирање', dateTime: DateTime(2025, 12, 8, 10, 30), classrooms: ['H1']),
    Exam(id: 8, subject: 'Визуелно програмирање', dateTime: DateTime(2025, 12, 9, 12, 0), classrooms: ['I1']),
    Exam(id: 9, subject: 'Веб базирани системи', dateTime: DateTime(2025, 12, 10, 14, 0), classrooms: ['J1']),
  ];

  @override
  void initState() {
    super.initState();
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            )),
        centerTitle: true,
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListView.builder(
          itemCount: exams.length,
          itemBuilder: (context, index) {
            final exam = exams[index];
            return ExamCard(exam: exam);
          },
        ),
      ),
    );
  }
}
