import 'package:feedu/features/role_selection/presentation/widgets/back_ground_card.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardInfoDashboard extends StatelessWidget {
  const CardInfoDashboard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.icon,
  });
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return BackGroundCard(
      maxWidth: 300,
      margin: EdgeInsets.all(6),
      width: 150, //height:150,
      padding: EdgeInsets.all(4),
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),

                Gap(12),

                Column(
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    Gap(6),

                    Text(
                      value,
                      style: TextStyle(
                        color: color,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Gap(8),

                    Text(
                      subtitle,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Gap(8),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
