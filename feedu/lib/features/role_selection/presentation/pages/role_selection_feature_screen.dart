import 'package:feedu/core/navigation/routers.dart';
import 'package:feedu/features/role_selection/presentation/cubit/role_selection_cubit.dart';
import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:feedu/features/role_selection/presentation/widgets/role_selection_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class RoleSelectionFeatureScreen extends StatelessWidget {
  const RoleSelectionFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RoleSelectionCubit>();

    return Scaffold(
      body: SafeArea(
        maintainBottomViewPadding: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BackGroundCard(
              children: [
                Text(
                  "FeedU Logo",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Gap(8),
                Text(
                  "Welcome to FeedU 👋",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Gap(8),
                Text(
                  "-----",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Gap(22),

                Row(
                  children: [
                    Expanded(
                      child: RoleSelectionWidget(
                        icon: Icons.computer,
                        title: "Instructor",
                        subtitle: "Manage students\n& classrooms",
                        iconColor: Colors.blue,
                        bgColor: Color.fromARGB(246, 188, 238, 255),
                        onTap: () {
                          context.push(Routes.signIn,extra: false);
                        },
                      ),
                    ),
                    Gap(18),
                    Expanded(
                      child: RoleSelectionWidget(
                        icon: Icons.school_outlined,
                        title: "Student",
                        subtitle: "Track performance \n & assignments",
                        iconColor: Color.fromARGB(255, 107, 71, 225),
                        bgColor: Color.fromARGB(255, 216, 204, 255),
                        onTap: () {
                          context.push(Routes.signUp);
                        },
                      ),
                    ),
                  ],
                ),

                Gap(22),
                //
                Text(
                  "FeedU-2026",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
