import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/cubit/skill_breakdown_state.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/pages/skill_progress_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/skill_breakdown/presentation/cubit/skill_breakdown_cubit.dart';
class SkillBreakdownFeatureWidget extends StatelessWidget {
  const SkillBreakdownFeatureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          SkillBreakdownCubit(GetIt.I.get())..getSkillBreakdownMethod(),
      child: BlocBuilder<SkillBreakdownCubit, SkillBreakdownState>(
        builder: (context, state) {
          if (state is SkillBreakdownLoadingState) {
            return  Center(child: CircularProgressIndicator());
          }

          if (state is SkillBreakdownErrorState) {
            return Center(child: Text(state.message));
          }

          if (state is SkillBreakdownSuccessState) {
            return Padding(
              padding:  EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding:  EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 12,
                      offset:  Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text(
                      "Skill Breakdown",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                     SizedBox(height: 20),

                    ...List.generate(state.skills.length, (index) {
                      final skill = state.skills[index];

                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: index == state.skills.length - 1 ? 0 : 22,
                        ),
                        child: SkillProgressItem(skill: skill),
                      );
                    }),
                  ],
                ),
              ),
            );
          }

          return  SizedBox();
        },
      ),
    );
  }
}


/*
class SkillBreakdownFeatureWidget extends StatelessWidget {
  const SkillBreakdownFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SkillBreakdownCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final cubit = context.read<SkillBreakdownCubit>();
          return Column(
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [
              BlocBuilder<SkillBreakdownCubit, SkillBreakdownState>(
                builder: (context, state) {
                  /// loading
                  if (state is SkillBreakdownLoadingState) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  /// error
                  if (state is SkillBreakdownErrorState) {
                    return Center(child: Text(state.message));
                  }

                  /// success
                  if (state is SkillBreakdownSuccessState) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// title
                        const Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            "Skill Breakdown",
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// card
                        Container(
                          padding: const EdgeInsets.all(18),

                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),

                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 2,
                            ),
                          ),

                          child: Column(
                            children: List.generate(state.skills.length, (
                              index,
                            ) {
                              final skill = state.skills[index];

                              return Padding(
                                padding: EdgeInsets.only(
                                  bottom: index == state.skills.length - 1
                                      ? 0
                                      : 26,
                                ),

                                child: SkillProgressItem(skill: skill),
                              );
                            }),
                          ),
                        ),
                      ],
                    );
                  }

                  return const SizedBox();
                },
              ),
            ],
          );
        },
      ),
    );
  }
}*/
