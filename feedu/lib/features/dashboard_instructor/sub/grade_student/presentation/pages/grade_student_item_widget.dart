import 'package:flutter/material.dart';
import 'package:feedu/features/dashboard_instructor/sub/grade_student/domain/entities/grade_student_entity.dart';
import 'package:gap/gap.dart';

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

   Gap(8),

        Text(
          item.grade.toString(),
          style:  TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: Color(0xff198754),
          ),
        ),

    

        Text(
          item.projectName,
          style:  TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),

    Gap(10),

    // need customwidget it reapeted  think dana do it 

        Container(
          padding:  EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            item.type,
            style:  TextStyle(
              color: Colors.orange,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}