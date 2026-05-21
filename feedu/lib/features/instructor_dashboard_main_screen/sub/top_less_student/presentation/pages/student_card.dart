import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/student_rank_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class StudentCard extends StatelessWidget {
  const StudentCard({
    super.key,
    required this.student,
    required this.index,
    required this.isTop,
  });

  final StudentRankItem student;
  final int index;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    final percent = (student.averageGrade / 100).clamp(0.0, 1.0);

    final firstInitial =
        student.firstName.isNotEmpty ? student.firstName[0] : '';
    final lastInitial =
        student.lastName.isNotEmpty ? student.lastName[0] : '';

    final initials = '$firstInitial$lastInitial'.toUpperCase();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF8F9FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xffEEF0FA)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isTop
                    ? [
                        const Color(0xff6A5AE0),
                        const Color(0xff9D7CFF),
                      ]
                    : [
                        const Color(0xffFF8A65),
                        const Color(0xffFFB74D),
                      ],
              ),
            ),
            child: Text(
              initials.isEmpty ? '${index + 1}' : initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  student.fullName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xff1F2437),
                  ),
                ),
                const Gap(4),
                Text(
                  '${student.tasksCount} graded tasks',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xff7C8195),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Gap(8),
                LinearPercentIndicator(
                  padding: EdgeInsets.zero,
                  lineHeight: 7,
                  percent: percent,
                  animation: true,
                  animationDuration: 800,
                  barRadius: const Radius.circular(20),
                  backgroundColor: const Color(0xffE7E9F4),
                  linearGradient: LinearGradient(
                    colors: isTop
                        ? [
                            const Color(0xff6A5AE0),
                            const Color(0xffA78BFA),
                          ]
                        : [
                            const Color(0xffFF7043),
                            const Color(0xffFFB74D),
                          ],
                  ),
                ),
              ],
            ),
          ),
          const Gap(12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isTop
                  ? const Color(0xffEEEAFE)
                  : const Color(0xffFFF3E8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '${student.averageGrade}%',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isTop
                    ? const Color(0xff5B4FD6)
                    : const Color(0xffE86A33),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


/*
class StudentCard extends StatelessWidget {
  const StudentCard({
    super.key,
    required this.student,
    required this.index,
    required this.isTop,
  });

  final TopLessStudentEntity student;
  final int index;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    final percent = (student.grade / 100).clamp(0.0, 1.0);
    final initials ='${student.firstName[0]}${student.lastName[0]}'.toUpperCase();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xffF8F9FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xffEEF0FA)),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: isTop
                    ? [Color(0xff6A5AE0), Color(0xff9D7CFF)]
                    : [Color(0xffFF8A65), Color(0xffFFB74D)],
              ),
            ),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${student.firstName} ${student.lastName}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: Color(0xff1F2437),
                  ),
                ),
                const Gap(8),
                LinearPercentIndicator(
                  padding: EdgeInsets.zero,
                  lineHeight: 7,
                  percent: percent,
                  animation: true,
                  animationDuration: 800,
                  barRadius: const Radius.circular(20),
                  backgroundColor: const Color(0xffE7E9F4),
                  linearGradient: LinearGradient(
                    colors: isTop
                        ? [Color(0xff6A5AE0), Color(0xffA78BFA)]
                        : [Color(0xffFF7043), Color(0xffFFB74D)],
                  ),
                ),
              ],
            ),
          ),
          const Gap(12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isTop
                  ? const Color(0xffEEEAFE)
                  : const Color(0xffFFF3E8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              '${student.grade}%',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isTop
                    ? const Color(0xff5B4FD6)
                    : const Color(0xffE86A33),
              ),
            ),
          ),
        ],
      ),
    );
  }
}*/