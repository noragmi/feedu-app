import 'package:flutter/material.dart';

class TapbarDashboard extends StatelessWidget {
  const TapbarDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      child: Container(
        height: 30,

        padding: const EdgeInsets.all(5),

        decoration: BoxDecoration(
          color: const Color(0xff59A9FF),

          borderRadius: BorderRadius.circular(30),
        ),

        child: TabBar(
          dividerColor: Colors.transparent,

          indicatorSize: TabBarIndicatorSize.tab,

          indicator: BoxDecoration(
            color: Colors.white.withValues( alpha: .25),

            borderRadius: BorderRadius.circular(24),
          ),

          labelColor: Colors.white,

          unselectedLabelColor: Colors.white70,

          labelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),

          unselectedLabelStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),

          splashBorderRadius: BorderRadius.circular(24),

          overlayColor: WidgetStateProperty.all(
            Colors.transparent,
          ),

          tabs: const [
            Tab(text: "All Time"),
            Tab(text: "Monthly"),
            Tab(text: "Weekly"),
          ],
        ),
      ),
    );
  }
}