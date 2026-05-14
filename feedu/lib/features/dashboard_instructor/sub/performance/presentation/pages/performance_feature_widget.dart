import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/bar_char_widget.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/pages/buttoum_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:get_it/get_it.dart';
import 'package:feedu/features/dashboard_instructor/sub/performance/presentation/cubit/performance_cubit.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({super.key});
  

  @override
  Widget build(BuildContext context) {
    final weeks = ['W14', 'W13', 'W12', 'W11', 'W10', 'W9', 'W8', 'W7'];
    final scores = [95.0, 86.0, 95.0, 80.0, 86.0, 86.0, 86.0, 80.0];

    return Padding(
      padding:  EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
               Text(
                'Weekly Performance',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Last 8 weeks',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
            ],
          ),

       Gap(16),

          Container(
            padding:  EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              children: [
             
             BarCharWidget(scores: scores, weeks: weeks,),
             Divider(color: Colors.grey.withValues(alpha: 0.08)),

           Gap(9),

              Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    //changable not const it must be ranged 
                    BottomText(value: '4% ↑', title: 'Trend', color: Color.fromARGB(255, 11, 116, 209)),
                    BottomText(value: '83', title: 'Lowest', color: Color.fromARGB(255, 255, 152, 0)),
                    BottomText(value: '88', title: 'Average', color:  Color.fromARGB(255, 76, 175, 80)),
                    BottomText(value: '95', title: 'Best', color: Color.fromARGB(255, 11, 116, 209)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


/*
class PerformanceFeatureWidget extends StatelessWidget {
  const PerformanceFeatureWidget({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => PerformanceCubit(GetIt.I.get()),
      child: Builder(
        builder: (context) {
          final _ = context.read<PerformanceCubit>();
          return Column(
   crossAxisAlignment:  CrossAxisAlignment.center,
            children: [
          Text("this for test the widget its work correctly 33333")
              ],
            );
        },
      ),
    );
  }
}*/
