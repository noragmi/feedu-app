import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:feedu/features/student_dashboard/presentation/cubit/student_dashboard_cubit.dart';
import 'package:feedu/features/student_dashboard/presentation/pages/student_dashboard_feature_screen.dart';
import 'package:feedu/features/student_home/presentation/cubit/student_home_cubit.dart';
import 'package:feedu/features/student_home/presentation/pages/student_home_feature_screen.dart';
import 'package:feedu/features/student_notifications/presentation/cubit/student_notifications_cubit.dart';
import 'package:feedu/features/student_notifications/presentation/pages/student_notifications_feature_screen.dart';
import 'package:feedu/features/student_settings/presentation/cubit/student_settings_cubit.dart';
import 'package:feedu/features/student_settings/presentation/pages/student_settings_feature_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/student_navigation_screen/presentation/cubit/student_navigation_screen_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';

class StudentNavigationScreenFeatureScreen extends HookWidget {
  const StudentNavigationScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<StudentNavigationScreenCubit>();
    final pageController = usePageController();
    final selectedIndex = useState(0);
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: pageController,
        onPageChanged: (currentIndex) => selectedIndex.value = currentIndex,
        children: [
          BlocProvider(
            create: (context) => StudentHomeCubit(GetIt.I.get()),
            child: StudentHomeFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => StudentDashboardCubit(GetIt.I.get()),
            child: StudentDashboardFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => StudentNotificationsCubit(GetIt.I.get()),
            child: StudentNotificationsFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => StudentSettingsCubit(GetIt.I.get()),
            child: StudentSettingsFeatureScreen(),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: .only(bottom: 10),
        child: CrystalNavigationBar(
          outlineBorderColor: const Color.fromARGB(126, 167, 167, 167),
          borderWidth: 2,
          enableFloatingNavBar: true,
          currentIndex: selectedIndex.value,
          height: 10,
          unselectedItemColor: Colors.grey.shade100,
          selectedItemColor: Color(0xFF5C3DBB),
          onTap: (index) {
            selectedIndex.value = index;
            pageController.animateToPage(
              index,
              duration: Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          },
          items: [
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 0
                  ? Icons.home_rounded
                  : Icons.home_outlined,
              selectedColor: Color(0xFF5C3DBB),
              unselectedColor: Color(0xFF5C3DBB),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 1
                  ? Icons.pie_chart
                  : Icons.pie_chart_outline_sharp,
              selectedColor: Color(0xFF5C3DBB),
              unselectedColor: Color(0xFF5C3DBB),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 2
                  ? Icons.notifications
                  : Icons.notifications_outlined,
              selectedColor: Color(0xFF5C3DBB),
              unselectedColor: Color(0xFF5C3DBB),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 3
                  ? Icons.settings
                  : Icons.settings_outlined,
              selectedColor: Color(0xFF5C3DBB),
              unselectedColor: Color(0xFF5C3DBB),
            ),
          ],
        ),
      ),
    );
  }
}
