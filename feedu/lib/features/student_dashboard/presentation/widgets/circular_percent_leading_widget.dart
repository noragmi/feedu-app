import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:sizer/sizer.dart';

class CircularPercentLeadingWidget extends StatelessWidget {
  const CircularPercentLeadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.w),
      child: CircularPercentIndicator(
        radius: 5.h,
        lineWidth: 5,
        percent: 0.70,
        center: Text(
          '70%',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 10.sp,
          ),
        ),
        progressColor: Colors.white,
        backgroundColor: Colors.white.withAlpha(60),
      ),
    );
  }
}
