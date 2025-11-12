import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lab1/models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd.MM.yyyy - HH:mm').format(exam.dateTime);
    final now = DateTime.now();
    final isPast = exam.dateTime.isBefore(now);

    final borderColor = isPast ? Colors.grey.shade500 : Colors.red.shade200;
    final shadowColor =
    isPast ? Colors.grey.withOpacity(0.3) : Colors.redAccent.withOpacity(0.4);
    final titleColor = isPast ? Colors.black45 : Colors.black87;
    final textColor = isPast ? Colors.black38 : Colors.black54;

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, "/details", arguments: exam);
      },
      child: Card(
        elevation: 6,
        shadowColor: shadowColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: borderColor, width: 2),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subject,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      color: isPast ? Colors.grey : Colors.redAccent, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    formattedDate,
                    style: TextStyle(fontSize: 16, color: textColor),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              const Divider(thickness: 1),

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.location_on_outlined,
                      color: isPast ? Colors.grey : Colors.redAccent, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.classrooms.join(', '),
                      style: TextStyle(fontSize: 16, color: titleColor),
                    ),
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
