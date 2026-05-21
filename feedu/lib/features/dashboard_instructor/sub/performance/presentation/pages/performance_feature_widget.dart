import 'package:feedu/core/widgets/loading_widget.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_cubit.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_state.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/bar_char_widget.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/buttoum_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';

class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({
    super.key,
    required this.bootcampId,
  });

  final String bootcampId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PerformanceCubit(GetIt.I.get())
        ..getPerformanceMethod(bootcampId: bootcampId),
      child: BlocBuilder<PerformanceCubit, PerformanceState>(
        builder: (context, state) {
          if (state is PerformanceLoadingState) {
            return const Center(child: LoadingWidget());
          }

          if (state is PerformanceErrorState) {
            return _MessageCard(
              title: 'Something went wrong',
              message: state.message,
            );
          }

          if (state is PerformanceEmptyState) {
            return _MessageCard(
              title: 'No Data',
              message: state.message,
            );
          }

          if (state is PerformanceSuccessState) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xffEEF0F6)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 22,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xff6A5AE0),
                                Color(0xff9D7CFF),
                              ],
                            ),
                          ),
                          child: const Icon(
                            Icons.bar_chart_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const Gap(12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Students Performance',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Color(0xff1F2437),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Gap(3),
                              Text(
                                'Total grades for each student',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Color(0xff8A90A2),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xffF1EEFF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            '${state.studentsCount} Students',
                            style: const TextStyle(
                              color: Color(0xff6A5AE0),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Gap(22),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SizedBox(
                        width: state.students.length <= 6
                            ? MediaQuery.of(context).size.width - 68
                            : state.students.length * 62,
                        child: BarCharWidget(
                          students: state.students,
                        ),
                      ),
                    ),
                    const Gap(10),
                    const Text(
                      'Tap or hold a bar to show student name and grade.',
                      style: TextStyle(
                        color: Color(0xff8A90A2),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Gap(16),
                    Divider(
                      color: Colors.grey.withValues(alpha: 0.12),
                    ),
                    const Gap(14),
                    Row(
                      children: [
                        BottomText(
                          value: state.totalGrades.round().toString(),
                          title: 'Total',
                          color: const Color(0xff6A5AE0),
                        ),
                        const Gap(8),
                        BottomText(
                          value: state.studentsCount.toString(),
                          title: 'Students',
                          color: const Color(0xff0B74D1),
                        ),
                        const Gap(8),
                        BottomText(
                          value: state.averageGrade.round().toString(),
                          title: 'Average',
                          color: const Color(0xff4CAF50),
                        ),
                        const Gap(8),
                        BottomText(
                          value: state.lowestGrade.round().toString(),
                          title: 'Lowest',
                          color: const Color(0xffFF9800),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffEEF0F6)),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: Color(0xff6A5AE0),
          ),
          const Gap(12),
          Expanded(
            child: Text(message),
          ),
        ],
      ),
    );
  }
}