import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/dashboard_instructor/presentation/widgets/dashboard_instructor_widget.dart';
import 'package:feedu/features/dashboard_instructor/presentation/widgets/tapbar_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/presentation/cubit/dashboard_instructor_cubit.dart';

class DashboardInstructorFeatureScreen extends StatelessWidget {
  const DashboardInstructorFeatureScreen({super.key, required this.studentName});
  final String studentName;
  @override
  Widget build(BuildContext context) {
    final _ = context.read<DashboardInstructorCubit>();

    return DefaultTabController(
       length: 3,
      child: Scaffold(
        appBar:   CustomAppBarWidget(isStudent: false, canNavigateBack: false,content: 
         CustomAppBarWidget(isStudent: false, canNavigateBack:  true,toolbarHeight:100,bottom: PreferredSize(   preferredSize: Size.fromHeight(80),
   child:TapbarDashboard(),),),)
        
        
         ,
 
             body: TabBarView(
          children: [

           //here just for tap bar
            DashboardInstructorWidget(filter: 'All',),
            DashboardInstructorWidget(filter:'Monthly'),
            DashboardInstructorWidget(filter:'Weekly'),
          ],
        ),
      ),
    );
  }
}
