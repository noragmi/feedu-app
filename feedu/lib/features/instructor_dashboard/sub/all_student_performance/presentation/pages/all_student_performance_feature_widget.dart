import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/pages/show_more_botton.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/pages/student_card_custom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/cubit/all_student_performance_cubit.dart';
import 'package:go_router/go_router.dart';
/* 
the information must be in the same boot-camp and also all the member 
it should be presented in beautiful way 

 */

class AllStudentPerformanceFeatureWidget extends HookWidget {
  const AllStudentPerformanceFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
     final showAll = useState(false);

    final students = const [
      (
        name: 'Sara Al-Omari',
        status: 'Passed',
        subtitle: 'submitted 27/27',
        initials: 'SA',
        submitted: 27,
        total: 27,
      ),

      (
        name: 'Nora Al-Gamdi',
        status: 'In Progress',
        subtitle: 'submitted 24/27',
        initials: 'NO',
        submitted: 24,
        total: 27,
      ),

      (
        name: 'Mohammad Al-Ghamdi',
        status: 'Passed',
        subtitle: 'submitted 26/27',
        initials: 'MO',
        submitted: 26,
        total: 27,
      ),

      (
        name: 'Khalid Al-Mutairi',
        status: 'Not Passed',
        subtitle: 'needs support - 19/27',
        initials: 'KH',
        submitted: 19,
        total: 27,
      ),
    ];

    // اذا ضغط Show All يطلع الكل
    final visibleStudents = showAll.value
        ? students
        : students.take(4).toList();

    return BlocProvider(
      create: (context) => AllStudentPerformanceCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<AllStudentPerformanceCubit>();
          return Column(children: [




              Column(
      children: [

        const Text(
          'Student Performance',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),

          child: ListView.separated(
            shrinkWrap: true,
          //  physics: const NeverScrollableScrollPhysics(),
            itemCount: visibleStudents.length,

            separatorBuilder: (_, __) => Divider(
              color: Colors.grey.shade300,
              thickness: 1,
              height: 24,
            ),

            itemBuilder: (context, index) {
              final student = visibleStudents[index];

              return StudentCardCustomWidget(
           

                // هنا الانتقال للتفاصيل
                onTap: () {
                  context.push(
                    Routes.dashboardInstructor,
                    // تمرير اسم الطالب
                    extra: "ha",
                  );
                },
              );
            },
          ),
        ),


        ShowMoreBotton(
          isExpanded: showAll.value,
          moreCount: students.length - 4,

          // تغيير الحالة بدون StatefulWidget
          onTap: () {
            showAll.value = !showAll.value;
          },
        ),
      ],
     )
  

              ],
            );
        },
      ),
    );
  }
}
