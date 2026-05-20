import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/dashboard_instructor/presentation/widgets/tapbar_dashboard.dart';
import 'package:feedu/features/instructor_dashboard/presentation/widgets/card_info_dashboard.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/widgets/instructor_dashboard_main_screen_widget.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/sub/top_less_student/presentation/pages/top_less_student_feature_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/cubit/instructor_dashboard_main_screen_cubit.dart';

class InstructorDashboardMainScreenFeatureScreen extends StatelessWidget {
  const InstructorDashboardMainScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
      final _ = context.read<InstructorDashboardMainScreenCubit>();
//TapbarDashboard
    return DefaultTabController(
      length:3,
      child: Scaffold(
        appBar:  CustomAppBarWidget( isStudent: false,centerTitle: true ,content: Text('Student Details',  style:TextStyle(color: Colors.white),), canNavigateBack:  false,toolbarHeight:200,bottom:  PreferredSize(   preferredSize: Size.fromHeight(80),
                     child:TapbarDashboard(),),),
        body: TabBarView( children: [
      
          InstructorDashboardMainScreenWidget(),
          InstructorDashboardMainScreenWidget(),
          InstructorDashboardMainScreenWidget()
      /*
        Column(children: [ Row(
                  mainAxisAlignment:MainAxisAlignment.center,
                  children: [
          
                    // this widget must be change 
                  // the grade task should be check
                    CardInfoDashboard(
                      title: 'Pending Grade',
                      value: '7',// this bart changeable 
                      subtitle: 'Need review',
                      color: Color(0xffFF7A1A),
                      icon: Icons.add_box_outlined,
                    ),
          
          // the total grade it submmited 
                    CardInfoDashboard(
                      title: 'Class Average',
                      value: '84%',
                      subtitle: 'Grade submission',
                      color: Color(0xff25B96F),
                      icon: Icons.bolt_outlined,
                    ),
                    
                  ],
                ),
                // top 5 it may not 5 
              // the performance  for the student 
          
         TopLessStudentFeatureWidget(
        bootcampId: 'test-bootcamp-id',
        isTop: true,
      )
            // bottom 5 it may not 5 
         ,  TopLessStudentFeatureWidget(
        bootcampId: 'test-bootcamp-id',
        isTop: true,
      )
              
            ],
          ),*/
      
         ],
         
        ),
      ),
    );
  }
}
