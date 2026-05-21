import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/domain/entities/student_rank_item.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/pages/student_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TopLessStudentCard extends StatelessWidget {
  const TopLessStudentCard({
    super.key,
    required this.students,
    required this.isTop,
  });

  final List<StudentRankItem> students;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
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
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  isTop ? 'Top 5 Students 🏆' : 'Bottom 5 Students',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Real Data',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Gap(16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: students.length,
              separatorBuilder: (_, __) => const Gap(10),
              itemBuilder: (context, index) {
                return StudentCard(
                  student: students[index],
                  index: index,
                  isTop: isTop,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

