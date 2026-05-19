import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/cubit/top_less_student_cubit.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../domain/entities/top_less_student_entity.dart';
import '../cubit/top_less_student_state.dart';

class TopLessStudentFeatureWidget extends StatelessWidget {
  const TopLessStudentFeatureWidget({
    super.key,
    required this.bootcampId,
    this.isTop = true,
  });

  final String bootcampId;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = TopLessStudentCubit(GetIt.I.get());

        if (isTop) {
          cubit.getTopStudentMethod(bootcampId: bootcampId);
        } else {
          cubit.getLessStudentMethod(bootcampId: bootcampId);
        }

        return cubit;
      },
      child: BlocBuilder<TopLessStudentCubit, TopLessStudentState>(
        builder: (context, state) {
          if (state is TopLessStudentLoadingState) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is TopLessStudentEmptyState) {
            return _EmptyStudentCard(message: state.message);
          }

          if (state is TopLessStudentErrorState) {
            return _ErrorStudentCard(message: state.message);
          }

          if (state is TopLessStudentSuccessState) {
            return _TopLessStudentCard(
              students: state.students,
              isTop: state.isTop,
            );
          }

          return  SizedBox.shrink();
        },
      ),
    );
  }
}










class _TopLessStudentCard extends StatelessWidget {
  const _TopLessStudentCard({
    required this.students,
    required this.isTop,
  });

  final List<TopLessStudentEntity> students;
  final bool isTop;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
                 Text(
                isTop ? 'Top 5 🏆' : 'Less 5',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff1F2437),
                ),
              ),
              const Text(
                'Full bootcamp',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
             
            ],
          ),
          const SizedBox(height: 14),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: students.length,
            separatorBuilder: (_, __) => const Divider(height: 20),
            itemBuilder: (context, index) {
              return _StudentGradeItem(
                student: students[index],
                rank: index + 1,
              );
            },
          ),
        ],
      ),
    );
  }
}































class _StudentGradeItem extends StatelessWidget {
  const _StudentGradeItem({
    required this.student,
    required this.rank,
  });

  final TopLessStudentEntity student;
  final int rank;

  @override
  Widget build(BuildContext context) {
    // percent_indicator accepts value from 0.0 to 1.0
    // so 94 becomes 0.94
    final double percent = (student.grade / 100).clamp(0.0, 1.0);

    final bool isPassed = student.status.toLowerCase() == 'passed';

    final Color mainColor =
        isPassed ? const Color(0xff2DBE84) : const Color(0xff6C55C9);

    final Color lightColor =
        isPassed ? const Color(0xffDDF8EC) : const Color(0xffEEE9FF);

    return Row(
      children: [
        Text(
          student.grade.toString(),
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: mainColor,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  student.lastName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xff25283D),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: lightColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      student.status,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: mainColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: LinearPercentIndicator(
                      padding: EdgeInsets.zero,
                      lineHeight: 4,
                      percent: percent,
                      animation: true,
                      animationDuration: 700,
                      barRadius: const Radius.circular(10),
                      backgroundColor: const Color(0xffE8E8F2),
                      progressColor: mainColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        CircleAvatar(
          radius: 17,
          backgroundColor: lightColor,
          child: Text(
            student.firstName,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 28,
          height: 28,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xffDDF8EC),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Text(
            rank.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xff16885A),
            ),
          ),
        ),
      ],
    );
  }
}










class _EmptyStudentCard extends StatelessWidget {
  const _EmptyStudentCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Center(
        child: Text(
          message,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}









class _ErrorStudentCard extends StatelessWidget {
  const _ErrorStudentCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xffFFF1F1),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Center(
        child: Text(
          message,
          style: const TextStyle(
            color: Colors.red,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
/*
class TopLessStudentFeatureWidget extends StatelessWidget {
  const TopLessStudentFeatureWidget({super.key, required this.topLessStudent});
final String topLessStudent ;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TopLessStudentCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<TopLessStudentCubit>();
          return Column(children: [





              
              ],
            );
        },
      ),
    );
  }
}
*/