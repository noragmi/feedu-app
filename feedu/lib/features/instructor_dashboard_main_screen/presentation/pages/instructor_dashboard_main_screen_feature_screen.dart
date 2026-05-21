import 'package:feedu/core/common/widgets/custom_app_bar_widget.dart';
import 'package:feedu/features/dashboard_instructor/presentation/widgets/tapbar_dashboard.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/widgets/instructor_dashboard_main_screen_widget.dart';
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
     
      
         ],
         
        ),
      ),
    );
  }
}
