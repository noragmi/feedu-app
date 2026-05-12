import 'package:flutter/material.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';

class GradeStudentItemWidget extends StatelessWidget {
  const GradeStudentItemWidget({
    super.key,
    required this.item,
  });

  final GradeStudentEntity item;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: const Color(0xffE8F3EF),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            item.status,
            style: const TextStyle(
              color: Color(0xff198754),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        const SizedBox(width: 20),

        Text(
          item.grade.toString(),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xff198754),
          ),
        ),

        const Spacer(),

        Text(
          item.projectName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),

        const SizedBox(width: 14),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            item.type,
            style: const TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}