import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/pages/avatar_custom_widget.dart';
import 'package:flutter/material.dart';

class StudentCardCustomWidget extends StatelessWidget {
  const StudentCardCustomWidget({super.key, required this.onTap});
 final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // هنا الضغط على الطالب والانتقال للتفاصيل
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            const Icon(Icons.arrow_back_ios_new, size: 24),

            const SizedBox(width: 22),

          //  StudentStatusBadge(status: student.status),

          //  const Spacer(),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                 'student.name '  ,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('student.subtitle'
                   ,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),

            const SizedBox(width: 16),

            AvatarCustomWidget(
              initials: "ha",
              status: "Passed",
            ),
          ],
        ),
      ),
    );
  }
}
