import 'package:crystal_navigation_bar/crystal_navigation_bar.dart';
import 'package:feedu/features/instructor_dashboard/presentation/cubit/instructor_dashboard_cubit.dart';
import 'package:feedu/features/instructor_dashboard/presentation/pages/instructor_dashboard_feature_screen.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/cubit/instructor_dashboard_main_screen_cubit.dart';
import 'package:feedu/features/instructor_dashboard_main_screen/presentation/pages/instructor_dashboard_main_screen_feature_screen.dart';
import 'package:feedu/features/instructor_home/presentation/cubit/instructor_home_cubit.dart';
import 'package:feedu/features/instructor_home/presentation/pages/instructor_home_feature_screen.dart';
import 'package:feedu/features/instructor_notifications/presentation/cubit/instructor_notifications_cubit.dart';
import 'package:feedu/features/instructor_notifications/presentation/pages/instructor_notifications_feature_screen.dart';
import 'package:feedu/features/instructor_settings/presentation/cubit/instructor_settings_cubit.dart';
import 'package:feedu/features/instructor_settings/presentation/pages/instructor_settings_feature_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:feedu/features/instructor_navigation_screen/presentation/cubit/instructor_navigation_screen_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:get_it/get_it.dart';
// there is problem if the navigation bar should  not be in the content 
class InstructorNavigationScreenFeatureScreen extends HookWidget {
  const InstructorNavigationScreenFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final _ = context.read<InstructorNavigationScreenCubit>();
    final pageController = usePageController();
    final selectedIndex = useState(0);
    return Scaffold(
      extendBody: true,
      body: PageView(
        controller: pageController,
        onPageChanged: (currentIndex) => selectedIndex.value = currentIndex,
        children: [
          BlocProvider(
            create: (context) => InstructorHomeCubit(GetIt.I.get()),
            child: InstructorHomeFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => InstructorDashboardMainScreenCubit(GetIt.I.get()),
            child: InstructorDashboardMainScreenFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => InstructorNotificationsCubit(GetIt.I.get()),
            child: InstructorNotificationsFeatureScreen(),
          ),
          BlocProvider(
            create: (context) => InstructorSettingsCubit(GetIt.I.get()),
            child: InstructorSettingsFeatureScreen(),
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
              selectedColor: Color(0xFF0065D0),
              unselectedColor: Color(0xFF0065D0),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 1
                  ? Icons.pie_chart
                  : Icons.pie_chart_outline_sharp,
              selectedColor: Color(0xFF0065D0),
              unselectedColor: Color(0xFF0065D0),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 2
                  ? Icons.notifications
                  : Icons.notifications_outlined,
              selectedColor: Color(0xFF0065D0),
              unselectedColor: Color(0xFF0065D0),
            ),
            CrystalNavigationBarItem(
              icon: selectedIndex.value == 3
                  ? Icons.settings
                  : Icons.settings_outlined,
              selectedColor: Color(0xFF0065D0),
              unselectedColor: Color(0xFF0065D0),
            ),
          ],
        ),
      ),
    );
  }
}
