import 'package:feedu/features/dashboard_instructor/presentation/widgets/dashboard_instructor_widget.dart';
import 'package:feedu/features/dashboard_instructor/presentation/widgets/tapbar_dashboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/dashboard_instructor/presentation/cubit/dashboard_instructor_cubit.dart';

class DashboardInstructorFeatureScreen extends StatelessWidget {
  const DashboardInstructorFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<DashboardInstructorCubit>();

    return DefaultTabController(
       length: 3,
      child: Scaffold(
        appBar: AppBar(title: const Text('DashboardInstructor Feature Screen'),bottom:PreferredSize(   preferredSize: Size.fromHeight(80),
   child:TapbarDashboard(),)),
        body: TabBarView(
          children: [
            DashboardInstructorWidget(filter: 'All',),
            DashboardInstructorWidget(filter:'Monthly'),
            DashboardInstructorWidget(filter:'Weekly'),
          ],
        ),
      ),
    );
  }
}
