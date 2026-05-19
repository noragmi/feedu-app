import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';
import 'package:carousel_slider/carousel_slider.dart';

class LeaderboardSectionWidget extends StatelessWidget {
  const LeaderboardSectionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Leaderboard 🏆', style: Theme.of(context).textTheme.titleLarge),
        Text('7th Batch', style: Theme.of(context).textTheme.bodySmall),
        Gap(1.5.h),
        CarouselSlider(
          options: CarouselOptions(
            height: 18.h,
            enlargeCenterPage: true,
            viewportFraction: 0.45,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            autoPlayCurve: Curves.easeInOut,
          ),
          items: [
            _buildCard(context, 'S', 'Sara Alomari'),
            _buildCard(context, 'N', 'Nora Ahmed'),
            _buildCard(context, 'D', 'Dana Ali'),
          ],
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context, String initial, String name) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withAlpha(25), blurRadius: 8),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.green.shade100,
            child: Text(initial, style: Theme.of(context).textTheme.titleLarge),
          ),
          Gap(1.h),
          Text(
            name,
            style: Theme.of(context).textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
