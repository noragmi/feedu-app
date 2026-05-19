import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/instructor_dashboard/presentation/widgets/card_info_dashboard.dart';
import 'package:feedu/features/instructor_dashboard/sub/all_student_performance/presentation/pages/all_student_performance_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard/presentation/cubit/instructor_dashboard_cubit.dart';

class InstructorDashboardFeatureScreen extends StatelessWidget {
  const InstructorDashboardFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<InstructorDashboardCubit>();

    return Scaffold(
        extendBody: true,
          
      appBar: CustomAppBarWidget(
        isStudent: false,
        canNavigateBack: false,
        content: Text('dashboard instructor : '),
      ),
      body: SingleChildScrollView(
       padding: EdgeInsets.all(8),
        child: Column(
         crossAxisAlignment:CrossAxisAlignment.start,
spacing : 6.0,
          children: [
            Row(
              mainAxisAlignment:MainAxisAlignment.center,
              children: [

                // this widget must be chsnge 
                CardInfoDashboard(
                  title: 'Pending Grade',
                  value: '7',// this bart changable 
                  subtitle: 'Need review',
                  color: Color(0xffFF7A1A),
                  icon: Icons.add_box_outlined,
                ),

                CardInfoDashboard(
                  title: 'Class Average',
                  value: '84%',
                  subtitle: 'Grade submission',
                  color: Color(0xff25B96F),
                  icon: Icons.bolt_outlined,
                ),
                
              ],
            ),
           Text("Student Performance"),
           
           AllStudentPerformanceFeatureWidget(),
           ],
        ),

        // the student simple info ---- sub feature
      ),
    );
  }
}
